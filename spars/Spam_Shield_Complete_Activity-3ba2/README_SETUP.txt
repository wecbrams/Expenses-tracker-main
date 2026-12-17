SPAM SHIELD: COMPLETE ACTIVITY (teacher copy, contains the solution)

What is in this folder
- spam_shield.py      : the full working solution.
- spam_shield_app.py  : the Gradio web page (step 8). It uses spam_shield.py.
- requirements.txt    : gradio (needed only for the web page).

Setup
1. Python 3.10 or newer.
2. For the web page:  pip install -r requirements.txt

Run
- The filter:    python spam_shield.py        (Windows: py spam_shield.py)
- The web page:  python spam_shield_app.py    then open http://127.0.0.1:7860

Expected results (teacher): 8/10 as given (1 false positive, 1 false negative); USE_LEET = True gives 9/10;
THRESHOLD = 6 gives 8/10 (0 false positives, 2 false negatives).
Do not share this folder with students: the boilerplate zip is the student copy.
