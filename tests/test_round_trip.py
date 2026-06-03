import socket
import threading
import time
from typing import Optional

import grpc

from grpc_api_buf_example.client import say_hello
from grpc_api_buf_example.server import serve


def _free_port() -> int:
    with socket.socket() as sock:
        sock.bind(("127.0.0.1", 0))
        return int(sock.getsockname()[1])


def test_say_hello_round_trip() -> None:
    port = _free_port()
    thread = threading.Thread(target=serve, kwargs={"port": port}, daemon=True)
    thread.start()

    deadline = time.time() + 5
    last_error: Optional[Exception] = None
    while time.time() < deadline:
        try:
            assert say_hello("Miguel", port=port) == "Hello, Miguel!"
            return
        except grpc.RpcError as exc:  # server may still be starting
            last_error = exc
            time.sleep(0.1)

    raise AssertionError(f"server did not respond before timeout: {last_error}")
