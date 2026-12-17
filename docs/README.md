<!-- markdownlint-disable MD013 -->
<!-- Long lines in tables are fine -->

# `scoreto`

![scoreto logo](logo.svg){ align=right width="139" }

`scoreto` (rhymes on 'mosquito', not on 'didgeridoo') is an R package
to get an overview of all resources relevant for SCoRe.

`scoreto` is used in [the SCoRe user
documentation](https://nbisweden.github.io/SCoRe_user_doc/).

## Installation

```r
remotes::install_github("richelbilderbeek/scoreto")
```

## I want to [contribute](https://github.com/richelbilderbeek/scoreto/blob/main/CONTRIBUTING.md)

Awesome! See
[`CONTRIBUTING.md`](https://github.com/richelbilderbeek/scoreto/blob/main/CONTRIBUTING.md).

## Files used by continuous integration scripts

Filename                                    |Descriptions
--------------------------------------------|--------------------------------------------------------------------------------------------------------------------------------------
[`mlc_config.json`](https://github.com/richelbilderbeek/scoreto/blob/main/mlc_config.json)        |Configuration of the link checker, use `markdown-link-check --config mlc_config.json --quiet docs/**/*.md` to do link checking locally
[`.spellcheck.yml`](https://github.com/richelbilderbeek/scoreto/blob/main/.spellcheck.yml)        |Configuration of the spell checker, use `pyspelling -c .spellcheck.yml` to do spellcheck locally
[`.wordlist.txt`](https://github.com/richelbilderbeek/scoreto/blob/main/.wordlist.txt)            |Whitelisted words for the spell checker, use `pyspelling -c .spellcheck.yml` to do spellcheck locally
[`.markdownlint.jsonc`](https://github.com/richelbilderbeek/scoreto/blob/main/.markdownlint.jsonc)|Configuration of the Markdown linter, use `markdownlint "**/*.md"` to do markdown linting locally. The name of this file is a default name.
[`.markdownlintignore`](https://github.com/richelbilderbeek/scoreto/blob/main/.markdownlintignore)|Files ignored by the Markdown linter, use `markdownlint "**/*.md"` to do markdown linting locally. The name of this file is a default name.

## Links

- [Source code](https://github.com/richelbilderbeek/scoreto)
- [Functions](functions.md)
