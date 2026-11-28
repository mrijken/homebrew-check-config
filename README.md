# homebrew-check-config

## Development instructions

```shell
brew tap mrijken/homebrew-check-config
brew trust mrijken/check-config
brew audit --strict --online mrijken/homebrew-check-config/check-config
brew update  # when source is changed
brew install --build-from-source mrijken/homebrew-check-config/check-config
brew uninstall check-config
```