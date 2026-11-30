hostname := `hostname`
user := `whoami`

default:
    @just --choose

rebuild:
    nh os switch . -H {{hostname}}

# system-rebuild:
#     nh os switch . -H {{hostname}}
