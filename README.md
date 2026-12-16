# Find a visually similar symbol

**Sign design** · [Watch the animated Workbench lesson](https://originchaindb.com/university/#3503) · [Market Store](https://originchaindb.com/university/animated/market-store/index.html#find-a-visually-similar-symbol)

**What can go wrong with a similar icon?** A designer needs a right arrow for a menu. Image similarity can retrieve both arrows even though they tell a person to go different ways.

Look at the two silhouettes. A small turn changes their meaning more than their appearance. The sample uses a vector shortlist and a direction check.

## Get the project

Use Python 3.12. The included sample is fictional. You can start with the offline preview without credentials.

```sh
git clone https://github.com/originchaindb/example-find-a-visually-similar-symbol.git
cd example-find-a-visually-similar-symbol
python3 -m venv .venv
source .venv/bin/activate
python run.py --check
```

On Windows activate the environment with `.venv\Scripts\Activate.ps1`. The preview uses SQLite in memory. For the actual OriginChainDB exercise, continue below.

## Sample data

The editable input is [sample.json](sample.json). Each row has a unique `id`.

| id | shape | direction |
| --- | --- | --- |
| Go | Arrow | Right |
| Back | Arrow | Left |
| Halt | Square | None |

## Connect OriginChainDB

1. Create or choose a **development** database in [OriginChainDB](https://originchaindb.com/). Open **Connect** and copy its complete HTTPS database URL. Use a database access token that can create, insert into and read the sample table. Leave production data out of the exercise.
2. In a Bash or Zsh terminal, install the [Python SDK](https://github.com/originchaindb/originchaindb-python) and set the connection for this session. Paste the token at the hidden prompt. Keep it out of files and source control.

```sh
python -m pip install -r requirements.txt
export OC_URL='https://replace-with-the-database-address-from-Connect'
printf 'Database token > '
read -rs OC_TOKEN
echo
export OC_TOKEN
python run.py --live --load --check
```

3. The first load creates `unishop.symbols` and inserts the sample. Rerun with `python run.py --live --check` to read it without loading again. If a load fails partway, inspect that table first and start the exercise in a fresh sandbox. The script never drops an existing table.
4. To follow along in Workbench instead, open SQL and run [workbench.sql](workbench.sql) one statement at a time. Skip CREATE and INSERT if the sample already exists.

## Read the results

### 1. Inspect the data

```sql
SELECT id, shape
FROM unishop.symbols
ORDER BY id;
```

Inspect the shape names. Two cards say Arrow, while Halt has a square.

### 2. Answer the question

```sql
SELECT id, direction
FROM unishop.symbols
WHERE shape = 'Arrow'
ORDER BY id;
```

Read both direction fields. Go points right and Back points left. The project checks that label after retrieving the images.

```json
[
  {
    "id": "Back",
    "direction": "Left"
  },
  {
    "id": "Go",
    "direction": "Right"
  }
]
```

[expected.json](expected.json) contains both results captured on OriginChainDB. The check compares row values and counts without requiring a particular display order.

## Take it further

Try `python explore.py Left`. Compare the reference with the direction filter in sample.json.

![Go](images/Go.png) ![Back](images/Back.png) ![Halt](images/Halt.png)

The sample images are original synthetic drawings. The script encodes the three bundled pictures and writes a vector per picture to the practice table. Use only a disposable development database.

Install local inference with `python -m pip install -r model-requirements.txt`. On first use, the project downloads pinned public ONNX weights from Hugging Face. Computation runs locally on the CPU without a model API key. The sample database receives the records and, for image search, the derived vectors. Treat generated language as a draft and compare it to the original source. See the [CLIP model](https://huggingface.co/Xenova/clip-vit-base-patch32) and [FLAN-T5 model](https://huggingface.co/Xenova/flan-t5-small) for model details.

After the connected sample run, leave the environment variables set and run `python explore.py`.

## Try a change

Change the required direction to left. Keep a strict check for any detail that cannot be guessed from appearance.

Edit a local copy of `sample.json` and run `python run.py`. Leave off `--check` when you change the input. For a new connected run, use a fresh development database. Clear the terminal variables when you finish with `unset OC_TOKEN OC_URL`.
