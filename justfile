hostname := `hostname`
user := `whoami`

default:
    #@just --choose
    nh os switch . -H {{hostname}}

rebuild:
    nh os switch . -H {{hostname}}

# system-rebuild:
#     nh os switch . -H {{hostname}}
