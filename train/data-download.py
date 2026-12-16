# download_data.py
# Run on login node: python download_data.py --data-dir /path/to/shared/data

import argparse
import torchvision.datasets as datasets
import torchvision.transforms as transforms

parser = argparse.ArgumentParser()
parser.add_argument("--data-dir", type=str, default="./data")
args = parser.parse_args()

print(f"[*] Downloading MNIST to {args.data_dir} ...")
datasets.MNIST(args.data_dir, train=True,  download=True, transform=transforms.ToTensor())
datasets.MNIST(args.data_dir, train=False, download=True, transform=transforms.ToTensor())
print("[✓] MNIST download complete.")
