# ZSH AWS Vault Plugin

Enhanced AWS Vault integration for Zsh with convenient aliases and prompt integration.

## Overview

This plugin provides a set of convenient aliases and functions to streamline your AWS Vault workflow. It includes prompt integration to show your current AWS profile and simplifies common operations.

## Features

- **Convenient Aliases**: Short, memorable commands for all AWS Vault operations
- **Prompt Integration**: Display current AWS profile in your shell prompt
- **Status Information**: Quick overview of active sessions and available profiles
- **Auto-completion**: Tab completion for profile names
- **Colored Output**: Enhanced readability with color-coded messages

## Installation

### Oh My Zsh

1. Clone this repository into `$ZSH_CUSTOM/plugins`:

```bash
git clone https://github.com/SlavaYakovenko/zsh-aws-vault.git ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/aws-vault
```

2. Add the plugin to your plugins list in `~/.zshrc`:

```bash
plugins=(
    # other plugins...
    aws-vault
)
```

3. Restart your shell:

```bash
source ~/.zshrc
```

### Zinit

```bash
zinit load "SlavaYakovenko/zsh-aws-vault"
```

### Manual Installation

```bash
git clone https://github.com/SlavaYakovenko/zsh-aws-vault.git
source /path/to/zsh-aws-vault/aws-vault.plugin.zsh
```

## Requirements

- **Zsh 5.0+**
- **AWS Vault**: AWS credential management tool
  - **Mac**: `brew install aws-vault`
  - **Linux**: Download from [AWS Vault releases](https://github.com/99designs/aws-vault/releases)
  - See [official documentation](https://github.com/99designs/aws-vault) for other platforms

## Quick Start

1. Configure your AWS Vault:

```bash
aws-vault add dev
aws-vault add staging
aws-vault add prod
```

2. Test the plugin:

```bash
avll           # List all profiles
avst           # Show current status
```

3. Start working:

```bash
ave dev -- aws s3 ls
avl prod
```

## Available Commands

### Core Aliases

| Alias | Command | Description |
|-------|---------|-------------|
| `av` | `aws-vault` | Main aws-vault command |
| `ave` | `aws-vault exec` | Execute command with AWS credentials |
| `avl` | `aws-vault login` | Open AWS Console in browser |
| `avll` | `aws-vault list` | List all configured profiles |
| `avs` | `aws-vault server` | Start EC2 metadata credential server |

### Additional Commands

| Alias | Function | Description |
|-------|----------|-------------|
| `avst` | `aws_vault_status` | Show current AWS Vault status |
| `avhelp` | `aws_vault_help` | Show help and usage examples |

### Prompt Integration

| Function | Description |
|----------|-------------|
| `aws_vault_prompt_info` | Display current AWS profile in prompt |

## Usage Examples

### Basic Operations

```bash
# List all configured profiles
avll

# Check current status
avst

# Execute AWS CLI command with specific profile
ave dev -- aws s3 ls

# Open AWS Console in browser
avl prod

# Start credential server
avs dev
```

### Daily Workflow

```bash
# Check available profiles
avll

# Execute commands with dev profile
ave dev -- aws s3 ls s3://my-bucket
ave dev -- aws ec2 describe-instances

# Switch to different profile for another command
ave prod -- aws lambda list-functions

# Open console for quick checks
avl staging
```

### Advanced Usage

```bash
# Chain multiple AWS commands
ave dev -- bash -c "aws s3 ls && aws ec2 describe-instances"

# Use with other tools
ave prod -- terraform plan

# Start server for applications that need credentials
avs dev
```

## Prompt Integration

The plugin provides `aws_vault_prompt_info()` function to display the current AWS profile in your prompt.

### Setup in ~/.zshrc

Add current AWS profile to right prompt:

```bash
RPROMPT='$(aws_vault_prompt_info)'$RPROMPT
```

Or to left prompt:

```bash
PROMPT='$(aws_vault_prompt_info)'$PROMPT
```

### Example Prompt Output

When you have an active AWS Vault session:

```bash
[aws:dev] ~/projects $
```

Without active session:

```bash
~/projects $
```

### Customization

The prompt shows:
- Profile name in cyan color
- Format: `[aws:profile-name]`
- Only appears when AWS Vault session is active

## Configuration

### AWS Vault Configuration

Configure profiles in `~/.aws/config`:

```ini
[profile dev]
region = us-east-1

[profile staging]
region = us-west-2

[profile prod]
region = eu-west-1
```

### Environment Variables

The plugin recognizes standard AWS Vault environment variables:

```bash
AWS_VAULT              # Current active profile
AWS_REGION             # AWS region
AWS_SESSION_EXPIRATION # Session expiration time
```

## Auto-completion

The plugin provides tab completion for profile names:

```bash
ave <TAB>    # Shows available profiles
avl <TAB>    # Shows available profiles
```

## Troubleshooting

### Common Issues

1. **"aws-vault command not found"**
   ```bash
   # Mac
   brew install aws-vault
   
   # Linux
   # Download from https://github.com/99designs/aws-vault/releases
   ```

2. **"No profiles configured"**
   ```bash
   # Add a profile
   aws-vault add dev
   
   # Or check your AWS config
   cat ~/.aws/config
   ```

3. **"Plugin not found"**
   - Make sure the plugin is in the correct directory
   - Verify `aws-vault` is in your `plugins=()` list in `~/.zshrc`
   - Restart your shell: `source ~/.zshrc`

4. **"Prompt not showing profile"**
   - Make sure you have an active AWS Vault session
   - Check that you've added prompt integration to your `~/.zshrc`
   - Verify with: `echo $AWS_VAULT`

### Debug Information

```bash
# Check plugin is loaded
type ave

# Verify AWS Vault installation
which aws-vault

# Check version
aws-vault --version

# Test profile listing
avll

# Check environment variables
echo $AWS_VAULT
```

## Advanced Features

### Silent Mode

To disable the initialization message, set before loading the plugin:

```bash
# In ~/.zshrc before plugins are loaded
export AWS_VAULT_PLUGIN_SILENT=1
```

### Custom Colors

The plugin uses predefined colors. To customize, modify the `AWS_VAULT_COLORS` array in the plugin file.

## Contributing

1. Fork the repository
2. Create a feature branch: `git checkout -b feature-name`
3. Make your changes and test them
4. Commit: `git commit -am 'Add feature'`
5. Push: `git push origin feature-name`
6. Submit a pull request

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## Changelog

### v.0.0.1 (Initial Release)
- Core aliases for AWS Vault commands
- Prompt integration showing current AWS profile
- Status command showing active session details
- Auto-completion for profile names
- Colored output for better readability
- Help command with usage examples

## Related Projects

- [AWS Vault](https://github.com/99designs/aws-vault) - The main AWS Vault project
- [ZSH Databricks Plugin](https://github.com/SlavaYakovenko/zsh-databricks) - Similar plugin for Databricks CLI

## Resources

- [AWS Vault Documentation](https://github.com/99designs/aws-vault)
- [AWS CLI Documentation](https://docs.aws.amazon.com/cli/)
- [Zsh Plugin Development](https://github.com/ohmyzsh/ohmyzsh/wiki/Customization)
