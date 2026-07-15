import asyncio
import websockets
import json
import numpy as np

# Pure-python compatible engine loader for Python 3.14
import ai_edge_litert.interpreter as litert
interpreter = litert.Interpreter(model_path="model.tflite")
interpreter.allocate_tensors()
input_details = interpreter.get_input_details()
output_details = interpreter.get_output_details()

MODEL_LABELS = ['noise', 'unknown', '下午好', '你好吗？', '好久不见', '早上好', '晚上好']
TARGET_FEATURES = 27232
# ... Keep the rest of your file exactly the same!