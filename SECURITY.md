# Security Policy

## Supported versions

Only images published from the latest release tag and their corresponding `latest` tags receive active security updates. Older tags remain available but should not be treated as maintained.

All images are rebuilt when base-image or package updates are adopted and released.

## Reporting a vulnerability

Report suspected vulnerabilities privately using GitHub's **Report a vulnerability** private reporting feature on the repository's Security tab. Do not open a public issue or pull request for an unreported vulnerability.

Include as much of the following as possible:

- Affected image name and tag or digest
- Vulnerable component and version
- Description of the issue and potential impact
- Reproduction steps or a proof of concept
- Any known mitigations
- Whether the report has been disclosed elsewhere

Do not include real secrets or sensitive data. If a safe report requires extra context, describe the data and wait for a maintainer to arrange a secure exchange.

## Response process

The maintainers will acknowledge reports, assess severity and impact, and coordinate a fix and release when appropriate. Timelines depend on the issue and upstream dependency availability. Please allow a reasonable period for investigation and remediation before public disclosure.

## Out-of-scope reports

The following are generally not accepted as vulnerabilities by themselves:

- Problems exclusively in an unmaintained upstream package with a supported patched version
- Local container misconfiguration outside the published image definition
- Expected behavior documented by the image's upstream base distribution
- Reports limited to an automated scan finding without evidence of exploitability or exposure

If uncertain, submit the report privately and include the scanner output and reasoning.
