#!/bin/bash
# in.txt を入力にして a.out を実行し、結果を画面と out.txt に出す
./a.out < in.txt | tee out.txt