# AWS Vault Plugin for Zsh
# Enhanced AWS Vault integration with convenient aliases and prompt integration

# Color definitions for output
typeset -A AWS_VAULT_COLORS
AWS_VAULT_COLORS=(
    reset     "%{$reset_color%}"
    bold      "%{$fg_bold[white]%}"
    error     "%{$fg_bold[red]%}"
    success   "%{$fg_bold[green]%}"
    info      "%{$fg_bold[blue]%}"
    warn      "%{$fg_bold[yellow]%}"
    profile   "%{$fg_bold[cyan]%}"
)

# Core aliases
alias av='aws-vault'
alias ave='aws-vault exec'
alias avl='aws-vault login'
alias avll='aws-vault list'
alias avs='aws-vault server'

# Function to check if aws-vault is installed
_aws_vault_check_installation() {
    if ! command -v aws-vault &> /dev/null; then
        echo "${AWS_VAULT_COLORS[error]}Error: aws-vault is not installed${AWS_VAULT_COLORS[reset]}"
        echo "${AWS_VAULT_COLORS[info]}Install: brew install aws-vault (Mac) or see https://github.com/99designs/aws-vault${AWS_VAULT_COLORS[reset]}"
        return 1
    fi
    return 0
}

# Get current AWS profile from environment
aws_vault_get_current_profile() {
    if [[ -n "$AWS_VAULT" ]]; then
        echo "$AWS_VAULT"
    else
        echo ""
    fi
}

# Display current AWS Vault status
aws_vault_status() {
    _aws_vault_check_installation || return 1
    
    local current_profile=$(aws_vault_get_current_profile)
    
    echo "${AWS_VAULT_COLORS[bold]}AWS Vault Status:${AWS_VAULT_COLORS[reset]}"
    echo ""
    
    if [[ -n "$current_profile" ]]; then
        echo "${AWS_VAULT_COLORS[info]}Current Profile:${AWS_VAULT_COLORS[reset]} ${AWS_VAULT_COLORS[profile]}$current_profile${AWS_VAULT_COLORS[reset]}"
        
        # Show session expiration if available
        if [[ -n "$AWS_SESSION_EXPIRATION" ]]; then
            echo "${AWS_VAULT_COLORS[info]}Session Expires:${AWS_VAULT_COLORS[reset]} $AWS_SESSION_EXPIRATION"
        fi
        
        # Show region if set
        if [[ -n "$AWS_REGION" ]]; then
            echo "${AWS_VAULT_COLORS[info]}Region:${AWS_VAULT_COLORS[reset]} $AWS_REGION"
        elif [[ -n "$AWS_DEFAULT_REGION" ]]; then
            echo "${AWS_VAULT_COLORS[info]}Region:${AWS_VAULT_COLORS[reset]} $AWS_DEFAULT_REGION"
        fi
    else
        echo "${AWS_VAULT_COLORS[warn]}No active AWS Vault session${AWS_VAULT_COLORS[reset]}"
    fi
    
    echo ""
    echo "${AWS_VAULT_COLORS[info]}Available profiles:${AWS_VAULT_COLORS[reset]}"
    aws-vault list
}

# Alias for status
alias avst='aws_vault_status'

# Prompt integration - display current AWS profile
aws_vault_prompt_info() {
    local current_profile=$(aws_vault_get_current_profile)
    
    if [[ -n "$current_profile" ]]; then
        echo "${AWS_VAULT_COLORS[profile]}[aws:$current_profile]${AWS_VAULT_COLORS[reset]} "
    fi
}

# Auto-completion for profile names
_aws_vault_profiles() {
    local profiles
    profiles=($(aws-vault list --profiles 2>/dev/null))
    _describe 'profiles' profiles
}

# Setup completions
compdef _aws_vault_profiles ave
compdef _aws_vault_profiles avl

# Optional: Add to right prompt (RPROMPT) automatically
# Uncomment the following line to enable automatic prompt integration
# RPROMPT='$(aws_vault_prompt_info)'$RPROMPT

# Help function
aws_vault_help() {
    cat << 'EOF'
AWS Vault Plugin - Available Commands:

Core Aliases:
  av       - aws-vault (main command)
  ave      - aws-vault exec (execute command with profile)
  avl      - aws-vault login (open browser login)
  avll     - aws-vault list (list all profiles)
  avs      - aws-vault server (start credential server)
  avst     - Show current AWS Vault status

Prompt Integration:
  aws_vault_prompt_info - Show current profile (use in PROMPT or RPROMPT)

Examples:
  ave dev -- aws s3 ls          # Execute AWS CLI with dev profile
  avl prod                      # Login to AWS console with prod profile
  avll                          # List all available profiles
  avst                          # Show current status

Prompt Setup:
  Add to ~/.zshrc for right prompt:
    RPROMPT='$(aws_vault_prompt_info)'$RPROMPT
  
  Or for left prompt:
    PROMPT='$(aws_vault_prompt_info)'$PROMPT

For more information: https://github.com/99designs/aws-vault
EOF
}

alias avhelp='aws_vault_help'

# Plugin initialization message
if [[ -z "$AWS_VAULT_PLUGIN_SILENT" ]]; then
    _aws_vault_check_installation > /dev/null 2>&1
    if [[ $? -eq 0 ]]; then
        echo "${AWS_VAULT_COLORS[success]}AWS Vault plugin loaded${AWS_VAULT_COLORS[reset]} - Type 'avhelp' for usage"
    fi
fi