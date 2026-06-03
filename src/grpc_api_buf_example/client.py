import grpc

from bufexample.hello.v1 import hello_pb2, hello_pb2_grpc


def say_hello(name: str, host: str = "127.0.0.1", port: int = 50051) -> str:
    target = f"{host}:{port}"
    with grpc.insecure_channel(target) as channel:
        stub = hello_pb2_grpc.HelloServiceStub(channel)
        response = stub.SayHello(hello_pb2.SayHelloRequest(name=name))
    return response.message


if __name__ == "__main__":
    print(say_hello("world"))
