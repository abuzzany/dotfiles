# Define color codes
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# Install zsh-autosuggestions
if [ ! -d "$HOME/.zsh/zsh-autosuggestions" ]; then
  git clone https://github.com/zsh-users/zsh-autosuggestions ~/.zsh/zsh-autosuggestions
  echo "source ~/.zsh/zsh-autosuggestions/zsh-autosuggestions.zsh" >>~/.zshrc
  printf "${GREEN}zsh-autosuggestions installed.${NC}\n"
else
  printf "${YELLOW}zsh-autosuggestions already installed. Skipping.${NC}\n"
fi

# Install zsh-syntax-highlighting
if [ ! -d "$HOME/.zsh/zsh-syntax-highlighting" ]; then
  git clone https://github.com/zsh-users/zsh-syntax-highlighting.git ~/.zsh/zsh-syntax-highlighting
  echo "source ~/.zsh/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh" >>~/.zshrc
  printf "${GREEN}zsh-syntax-highlighting installed.${NC}\n"
else
  printf "${YELLOW}zsh-syntax-highlighting already installed. Skipping.${NC}\n"
fi
