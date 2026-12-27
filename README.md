# transparent-models

Model files for the Transparent background remover. The app downloads them from
[release v1](../../releases/tag/v1) the first time it needs them, and falls back to the
original source if that fails.

These are unchanged copies. The app has each file's SHA-256 built in and refuses anything
that doesn't match, whichever place it came from.

| File | Model | Used for | License |
| --- | --- | --- | --- |
| `BiRefNet-general-epoch_244.onnx` | [BiRefNet](https://github.com/ZhengPeng7/BiRefNet) general | Best quality | [MIT](licenses/BiRefNet-LICENSE.txt), (c) 2024 ZhengPeng |
| `BiRefNet-general-bb_swin_v1_tiny-epoch_232.onnx` | [BiRefNet](https://github.com/ZhengPeng7/BiRefNet) lite | Faster | [MIT](licenses/BiRefNet-LICENSE.txt), (c) 2024 ZhengPeng |
| `isnet-general-use.onnx` | [IS-Net (DIS)](https://github.com/xuebinqin/DIS) general use | Fastest | [Apache-2.0](licenses/DIS-ISNet-LICENSE.txt), (c) Xuebin Qin. This is the project's license; it doesn't state one for the weights separately |
| `sam_vit_b_01ec64.encoder.quant.onnx`, `sam_vit_b_01ec64.decoder.quant.onnx` | [Segment Anything](https://github.com/facebookresearch/segment-anything) ViT-B, quantized | Click to fix | [Apache-2.0](licenses/segment-anything-LICENSE.txt), (c) Meta Platforms, Inc. |

The ONNX versions come from the release files of [rembg](https://github.com/danielgatis/rembg)
([MIT](licenses/rembg-LICENSE.txt), (c) 2020 Daniel Gatis). They are ONNX conversions of the
original models, and the Segment Anything files are also quantized.

## Checking a file

`models.tsv` lists every file's SHA-256, size and original source.

```
sha256sum BiRefNet-general-epoch_244.onnx
```

## Adding a file

Add a line to `models.tsv`, a row to the table above and the license to `licenses/`, then push. The
[Publish](.github/workflows/publish.yml) workflow downloads it from the source, checks it, and
adds it to the release. Published files are never replaced; a new version gets a new name.
