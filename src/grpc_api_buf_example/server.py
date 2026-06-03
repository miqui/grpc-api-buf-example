from concurrent import futures
import logging

import grpc

from bufexample.hello.v1 import hello_pb2, hello_pb2_grpc


class HelloService(hello_pb2_grpc.HelloServiceServicer):
    def SayHello(
        self,
        request: hello_pb2.SayHelloRequest,
        context: grpc.ServicerContext,
    ) -> hello_pb2.SayHelloResponse:
        name = request.name.strip() or "world"
        return hello_pb2.SayHelloResponse(message=f"Hello, {name}!")


def serve(host: str = "127.0.0.1", port: int = 50051) -> None:
    server = grpc.server(futures.ThreadPoolExecutor(max_workers=4))
    hello_pb2_grpc.add_HelloServiceServicer_to_server(HelloService(), server)
    listen_addr = f"{host}:{port}"
    server.add_insecure_port(listen_addr)
    server.start()
    logging.info("gRPC server listening on %s", listen_addr)
    try:
        server.wait_for_termination()
    except KeyboardInterrupt:
        logging.info("Stopping gRPC server")
        server.stop(grace=1)


if __name__ == "__main__":
    logging.basicConfig(level=logging.INFO)
    serve()
