# T1 Q2 · Quicksort on 64 KiB RAM

From the repository root with the course tools on PATH, run `bash notes/t1-q2/reproduce.sh`. This builds both ELFs in a fresh directory and compares both complete retirement logs byte for byte. The first make invocation of the simulator should report Error 69 (make status 2). The second must exit successfully and match the expected output.

[Prediction](../t1-q2.md) at 17a68f9. Both original simulator transcripts retain their prediction stamps and original paths.

| Layout | Console | Retirement log | Outcome |
| --- | --- | --- | --- |
| Shared 4 MiB script | [original.txt](original.txt) | [original.log](original.log) | Predicted store fault at PC 0x80000194. Observed halt 5 and harness exit 69. |
| [64 KiB script](link.ld) | [fixed.txt](fixed.txt) | [fixed.log](fixed.log) | Store accepted at 0x8000fff4. Sorted 200 values, exit 0. |

The original SP after allocating 32 bytes was 0x803fffe0. Adding 20 gives 0x803ffff4, outside RAM. The corrected script reserves 32 KiB for the stack so the static image ending at 0x80002550 fits below 0x80008000. The shared linker script and RTL remain unchanged.
