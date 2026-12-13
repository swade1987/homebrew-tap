Security policy
===============

This tap holds Homebrew formulae. Each formula builds a project from that project's own release source, so most vulnerabilities belong to the project, not the tap.

Where to report
---------------

Report privately, never in a public issue, pull request or discussion:

- **A vulnerability in a tool**: use that project's own policy. For whatsapp-mcp, see [its security policy](https://github.com/swade1987/whatsapp-mcp/blob/main/SECURITY.md). For agenc, see [its security policy](https://github.com/swade1987/agenc/blob/main/SECURITY.md).
- **A vulnerability in the tap itself**: use GitHub's private vulnerability reporting here: open the **Security** tab and choose **Report a vulnerability**, or go straight to <https://github.com/swade1987/homebrew-tap/security/advisories/new>.

The tap itself is in scope when it could:

- make `brew install` build from source other than the project's published release, or skip the `sha256` check
- let the `bump` workflow commit a formula that was not installed and tested first
- give a workflow more access than it needs, or run code from a pull request with the repository's write token

What happens next
-----------------

These are targets, not guarantees: acknowledgement within 3 business days, and an initial assessment within 10 business days. Accepted reports are fixed in this repository and disclosed through a GitHub security advisory once the fix is available.
