// ignore: unused_import
import 'package:flutter/material.dart' show Color;
import '../models/category.dart';
import '../models/question.dart';
import '../theme/app_theme.dart';

final List<QuizCategory> quizCategories = [
  // ── PASSWORD SECURITY ────────────────────────────────────────────────
  QuizCategory(
    id: 'password',
    title: 'Password Security',
    subtitle: 'Master strong authentication',
    emoji: '🔐',
    accentColor: AppTheme.neonCyan,
    questions: [
      const QuizQuestion(
        question: 'What is the minimum recommended length for a strong password?',
        options: ['6 characters', '8 characters', '12 characters', '16+ characters'],
        correctIndex: 3,
        explanation: 'Security experts recommend 16+ characters. Longer passwords exponentially increase brute-force resistance.',
      ),
      const QuizQuestion(
        question: 'Which of the following is the STRONGEST password?',
        options: ['Password123', 'p@\$\$w0rd', 'Xk9#mP2\$vQ7!nL4w', 'MyDogFluffy2024'],
        correctIndex: 2,
        explanation: 'Random combinations of uppercase, lowercase, numbers, and symbols are hardest to crack.',
      ),
      const QuizQuestion(
        question: 'What is a Password Manager?',
        options: [
          'A person who manages company passwords',
          'Software that securely stores and generates passwords',
          'A browser feature that saves passwords in plain text',
          'An antivirus component'
        ],
        correctIndex: 1,
        explanation: 'Password managers encrypt and store credentials, letting you use unique strong passwords everywhere.',
      ),
      const QuizQuestion(
        question: 'What does Multi-Factor Authentication (MFA) require?',
        options: [
          'Just a very long password',
          'Two or more verification factors',
          'Biometric scan only',
          'A security question'
        ],
        correctIndex: 1,
        explanation: 'MFA combines something you know, something you have, and/or something you are.',
      ),
      const QuizQuestion(
        question: 'Which practice is MOST dangerous for password security?',
        options: [
          'Using a password manager',
          'Enabling MFA',
          'Reusing the same password on multiple sites',
          'Changing passwords regularly'
        ],
        correctIndex: 2,
        explanation: 'Password reuse means one breach exposes all your accounts — a credential stuffing attack.',
      ),
      const QuizQuestion(
        question: 'What is a "dictionary attack"?',
        options: [
          'Hacking by modifying dictionaries',
          'Trying common words and phrases as passwords',
          'Translating passwords between languages',
          'A social engineering technique'
        ],
        correctIndex: 1,
        explanation: 'Attackers use lists of common words/passwords to guess credentials systematically.',
      ),
      const QuizQuestion(
        question: 'Which authentication method is considered MOST secure?',
        options: [
          'SMS OTP',
          'Email verification',
          'Hardware security key (FIDO2)',
          'Security questions'
        ],
        correctIndex: 2,
        explanation: 'Hardware keys like YubiKey provide phishing-resistant authentication via the FIDO2 standard.',
      ),
      const QuizQuestion(
        question: 'What is "credential stuffing"?',
        options: [
          'Creating fake credentials',
          'Using leaked username/password pairs on other services',
          'Overloading a login form',
          'Brute-forcing a single account'
        ],
        correctIndex: 1,
        explanation: 'Attackers buy breached credential databases and try them across hundreds of services automatically.',
      ),
      const QuizQuestion(
        question: 'How often should you change passwords for critical accounts?',
        options: [
          'Never — just use a strong password once',
          'Every week',
          'When there is a suspected breach or compromise',
          'Every single day'
        ],
        correctIndex: 2,
        explanation: 'NIST now recommends changing passwords when compromised, not on arbitrary schedules.',
      ),
      const QuizQuestion(
        question: 'What makes a passphrase stronger than a traditional password?',
        options: [
          'It uses numbers only',
          'It is short and memorable',
          'Its length and randomness make brute-forcing impractical',
          'It contains only lowercase letters'
        ],
        correctIndex: 2,
        explanation: '"correct-horse-battery-staple" is 44 bits of entropy — far stronger than "P@ss1".',
      ),
    ],
  ),

  // ── PHISHING DETECTION ──────────────────────────────────────────────
  QuizCategory(
    id: 'phishing',
    title: 'Phishing Detection',
    subtitle: 'Spot the bait before you bite',
    emoji: '🎣',
    accentColor: AppTheme.warning,
    questions: [
      const QuizQuestion(
        question: 'Which URL is most likely a phishing attempt?',
        options: [
          'https://www.paypal.com/login',
          'https://paypa1.com/secure-login',
          'https://paypal.com/account',
          'https://www.paypal.com/help'
        ],
        correctIndex: 1,
        explanation: '"paypa1.com" uses the digit "1" instead of letter "l" — a classic typosquatting technique.',
      ),
      const QuizQuestion(
        question: 'What is "spear phishing"?',
        options: [
          'Mass phishing emails sent to millions',
          'Targeted phishing aimed at specific individuals',
          'Phishing via phone calls',
          'SMS-based phishing'
        ],
        correctIndex: 1,
        explanation: 'Spear phishing uses personal information about the target to craft convincing, customized attacks.',
      ),
      const QuizQuestion(
        question: 'An email says your bank account will be suspended unless you click immediately. This is:',
        options: [
          'A legitimate security alert',
          'A phishing email using urgency manipulation',
          'Normal bank communication',
          'A promotional offer'
        ],
        correctIndex: 1,
        explanation: 'Creating false urgency is a primary phishing tactic to bypass rational thinking.',
      ),
      const QuizQuestion(
        question: 'What should you do if you receive a suspicious email with an attachment?',
        options: [
          'Open it to see if it is dangerous',
          'Forward it to friends to warn them',
          'Delete it and report to IT/security team',
          'Reply asking if it is legitimate'
        ],
        correctIndex: 2,
        explanation: 'Never open suspicious attachments. Report them to your security team for analysis.',
      ),
      const QuizQuestion(
        question: 'What is "vishing"?',
        options: [
          'Video-based phishing',
          'Voice/phone-based phishing attacks',
          'Phishing via social media',
          'Visual phishing using fake logos'
        ],
        correctIndex: 1,
        explanation: 'Vishing uses phone calls where attackers impersonate banks, tech support, or government agencies.',
      ),
      const QuizQuestion(
        question: 'A legitimate company email would NEVER ask you to:',
        options: [
          'Reset your password via their official website',
          'Provide your full password via email',
          'Verify your identity for security',
          'Contact customer support'
        ],
        correctIndex: 1,
        explanation: 'No legitimate organization will ask for your password via email — ever.',
      ),
      const QuizQuestion(
        question: 'What is "smishing"?',
        options: [
          'Phishing via social media messages',
          'Phishing via SMS text messages',
          'Phishing via email spoofing',
          'Phishing via malicious apps'
        ],
        correctIndex: 1,
        explanation: 'Smishing = SMS + phishing. Attackers send fake texts claiming to be banks, delivery companies, etc.',
      ),
      const QuizQuestion(
        question: 'Which email header field is most commonly spoofed in phishing?',
        options: ['To:', 'From:', 'Subject:', 'Date:'],
        correctIndex: 1,
        explanation: 'The "From:" field is trivially spoofed. Always check the actual sender domain carefully.',
      ),
      const QuizQuestion(
        question: 'What does DMARC help prevent?',
        options: [
          'Malware downloads',
          'Email spoofing and domain impersonation',
          'SQL injection attacks',
          'Password brute-force attacks'
        ],
        correctIndex: 1,
        explanation: 'DMARC (Domain-based Message Authentication) verifies email sender authenticity to stop spoofing.',
      ),
      const QuizQuestion(
        question: 'How can you verify a suspicious link without clicking it?',
        options: [
          'Click it quickly and close the tab',
          'Hover over it to see the actual URL destination',
          'Forward the email to a friend',
          'Ignore it completely'
        ],
        correctIndex: 1,
        explanation: 'Hovering reveals the real URL. Mismatches between display text and actual URL indicate phishing.',
      ),
    ],
  ),

  // ── NETWORK SAFETY ──────────────────────────────────────────────────
  QuizCategory(
    id: 'network',
    title: 'Network Safety',
    subtitle: 'Secure your connections',
    emoji: '🌐',
    accentColor: AppTheme.neonGreen,
    questions: [
      const QuizQuestion(
        question: 'What does a VPN primarily provide?',
        options: [
          'Faster internet speeds',
          'Encrypted tunnel for internet traffic',
          'Protection against all viruses',
          'Free access to any website'
        ],
        correctIndex: 1,
        explanation: 'VPNs encrypt your traffic and mask your IP, protecting data on public networks.',
      ),
      const QuizQuestion(
        question: 'What is a "Man-in-the-Middle" (MITM) attack?',
        options: [
          'An attack from inside a company',
          'Intercepting communication between two parties',
          'Overwhelming a server with traffic',
          'Guessing passwords systematically'
        ],
        correctIndex: 1,
        explanation: 'MITM attackers secretly intercept and potentially alter communications between two parties.',
      ),
      const QuizQuestion(
        question: 'Why is public Wi-Fi potentially dangerous?',
        options: [
          'It is always slower than mobile data',
          'Anyone on the network could intercept unencrypted traffic',
          'It uses outdated hardware',
          'It blocks access to banking sites'
        ],
        correctIndex: 1,
        explanation: 'Public Wi-Fi is often unencrypted, allowing attackers to capture your unprotected data.',
      ),
      const QuizQuestion(
        question: 'What does HTTPS indicate about a website?',
        options: [
          'The site is completely safe and trustworthy',
          'Communication with the site is encrypted',
          'The site is government-approved',
          'The site has no malware'
        ],
        correctIndex: 1,
        explanation: 'HTTPS encrypts data in transit but does NOT guarantee the site itself is legitimate or safe.',
      ),
      const QuizQuestion(
        question: 'What is a firewall?',
        options: [
          'Physical barrier protecting servers',
          'Software/hardware that monitors and filters network traffic',
          'A type of antivirus program',
          'A network speed booster'
        ],
        correctIndex: 1,
        explanation: 'Firewalls act as gatekeepers, controlling incoming and outgoing traffic based on security rules.',
      ),
      const QuizQuestion(
        question: 'What is a DDoS attack?',
        options: [
          'Data Deletion on Disks System',
          'Distributed Denial of Service — overwhelming servers with traffic',
          'Direct Data on Secure Systems',
          'Dynamic Domain over Secure Sockets'
        ],
        correctIndex: 1,
        explanation: 'DDoS attacks flood servers with traffic from multiple sources, making services unavailable.',
      ),
      const QuizQuestion(
        question: 'Which Wi-Fi security protocol is currently MOST secure?',
        options: ['WEP', 'WPA', 'WPA2', 'WPA3'],
        correctIndex: 3,
        explanation: 'WPA3 (2018) is the latest standard with stronger encryption and protection against brute-force attacks.',
      ),
      const QuizQuestion(
        question: 'What is network segmentation?',
        options: [
          'Dividing a network into isolated zones to limit breach impact',
          'Speeding up network traffic',
          'Connecting multiple networks together',
          'Compressing network data'
        ],
        correctIndex: 0,
        explanation: 'Segmentation limits an attacker\'s lateral movement — a breach in one segment cannot spread easily.',
      ),
      const QuizQuestion(
        question: 'What does DNS spoofing (cache poisoning) do?',
        options: [
          'Speeds up DNS resolution',
          'Redirects users to malicious sites by corrupting DNS records',
          'Blocks access to dangerous websites',
          'Encrypts DNS queries'
        ],
        correctIndex: 1,
        explanation: 'DNS spoofing tricks your computer into visiting fake sites that look identical to real ones.',
      ),
      const QuizQuestion(
        question: 'What is the purpose of an Intrusion Detection System (IDS)?',
        options: [
          'Prevent all cyberattacks automatically',
          'Monitor network traffic and alert on suspicious activity',
          'Block all incoming connections',
          'Encrypt network communications'
        ],
        correctIndex: 1,
        explanation: 'IDS monitors for suspicious patterns and alerts administrators, but doesn\'t automatically block.',
      ),
    ],
  ),

  // ── MALWARE AWARENESS ──────────────────────────────────────────────
  QuizCategory(
    id: 'malware',
    title: 'Malware Awareness',
    subtitle: 'Know your digital enemies',
    emoji: '🦠',
    accentColor: AppTheme.danger,
    questions: [
      const QuizQuestion(
        question: 'What is ransomware?',
        options: [
          'Software that speeds up your PC',
          'Malware that encrypts files and demands payment for decryption',
          'A type of firewall',
          'A legitimate backup tool'
        ],
        correctIndex: 1,
        explanation: 'Ransomware encrypts your data and demands cryptocurrency payment for the decryption key.',
      ),
      const QuizQuestion(
        question: 'What is a Trojan horse in cybersecurity?',
        options: [
          'A strong encryption algorithm',
          'Malware disguised as legitimate software',
          'A hardware hacking device',
          'A type of network attack'
        ],
        correctIndex: 1,
        explanation: 'Like the mythical horse, Trojans appear useful but contain hidden malicious code.',
      ),
      const QuizQuestion(
        question: 'What distinguishes a virus from a worm?',
        options: [
          'Viruses are more dangerous than worms',
          'Worms self-replicate and spread without user action; viruses need a host file',
          'Viruses target mobile devices; worms target PCs',
          'There is no difference'
        ],
        correctIndex: 1,
        explanation: 'Worms spread autonomously across networks; viruses attach to files and activate when executed.',
      ),
      const QuizQuestion(
        question: 'What is spyware designed to do?',
        options: [
          'Protect your privacy',
          'Secretly collect information about a user\'s activities',
          'Speed up internet connections',
          'Block malicious websites'
        ],
        correctIndex: 1,
        explanation: 'Spyware silently monitors keystrokes, browsing habits, and credentials without your knowledge.',
      ),
      const QuizQuestion(
        question: 'What is a "zero-day" vulnerability?',
        options: [
          'A vulnerability fixed in zero days',
          'An unknown flaw exploited before vendors release a patch',
          'A vulnerability that takes zero effort to exploit',
          'A daily security update'
        ],
        correctIndex: 1,
        explanation: 'Zero-day flaws are unknown to the vendor — attackers exploit them before any patch exists.',
      ),
      const QuizQuestion(
        question: 'What is a botnet?',
        options: [
          'A network of robot-building machines',
          'A collection of infected computers controlled remotely by attackers',
          'A legitimate cloud computing network',
          'An AI-powered security tool'
        ],
        correctIndex: 1,
        explanation: 'Botnets (zombie networks) let attackers use thousands of infected machines for DDoS, spam, etc.',
      ),
      const QuizQuestion(
        question: 'How does adware typically enter a system?',
        options: [
          'Through physical hardware',
          'Bundled with free software downloads',
          'Via satellite signals',
          'Through printed documents'
        ],
        correctIndex: 1,
        explanation: 'Adware often hides in free app installers and displays unwanted ads or tracks browsing.',
      ),
      const QuizQuestion(
        question: 'What is a rootkit?',
        options: [
          'A legitimate system administration tool',
          'Malware that hides its presence by modifying the OS',
          'A type of password manager',
          'A network monitoring tool'
        ],
        correctIndex: 1,
        explanation: 'Rootkits conceal malicious activity at the OS level, making detection extremely difficult.',
      ),
      const QuizQuestion(
        question: 'What is the best first response to a ransomware infection?',
        options: [
          'Pay the ransom immediately',
          'Isolate the infected system and notify your security team',
          'Try to decrypt the files yourself',
          'Keep using the system normally'
        ],
        correctIndex: 1,
        explanation: 'Isolating the system prevents spread. Never pay ransom — it funds criminals and has no guarantee.',
      ),
      const QuizQuestion(
        question: 'What does anti-malware software use to detect threats?',
        options: [
          'Color analysis of file icons',
          'Signature databases, heuristics, and behavioural analysis',
          'File size comparison only',
          'Internet speed tests'
        ],
        correctIndex: 1,
        explanation: 'Modern AV combines known signatures, heuristic patterns, and sandbox behaviour analysis to catch threats.',
      ),
    ],
  ),

  // ── CRYPTO & BLOCKCHAIN SECURITY ────────────────────────────────────
  QuizCategory(
    id: 'crypto',
    title: 'Crypto & Blockchain',
    subtitle: 'Secure your digital assets',
    emoji: '🪙',
    accentColor: AppTheme.neonGold,
    questions: [
      const QuizQuestion(
        question: 'What is a cryptocurrency private key?',
        options: [
          'Your exchange account password',
          'A secret cryptographic key that proves ownership of your wallet',
          'The public address you share to receive funds',
          'A PIN code set by your exchange'
        ],
        correctIndex: 1,
        explanation: 'The private key is a 256-bit secret number that signs transactions. Anyone with it controls your funds.',
      ),
      const QuizQuestion(
        question: 'What is a "51% attack" on a blockchain?',
        options: [
          'Hacking 51% of user wallets simultaneously',
          'When one entity controls >50% of network hash power and can rewrite transactions',
          'Stealing 51% of coins from an exchange',
          'A phishing attack targeting 51% of users'
        ],
        correctIndex: 1,
        explanation: 'With majority hash power, an attacker can double-spend coins and reverse recent transactions.',
      ),
      const QuizQuestion(
        question: 'What is a "rug pull" in the crypto world?',
        options: [
          'A hardware wallet failure',
          'Developers suddenly abandoning a project and taking investor funds',
          'A market crash caused by regulation',
          'A type of wallet encryption method'
        ],
        correctIndex: 1,
        explanation: 'Rug pulls are exit scams: developers drain liquidity pools, crashing the token price to zero.',
      ),
      const QuizQuestion(
        question: 'Which type of wallet offers the MOST security for long-term crypto storage?',
        options: [
          'Hot wallet (exchange)',
          'Browser extension wallet',
          'Hardware wallet (cold storage)',
          'Mobile wallet app'
        ],
        correctIndex: 2,
        explanation: 'Hardware wallets keep private keys offline (air-gapped), making remote attacks impossible.',
      ),
      const QuizQuestion(
        question: 'What is a "seed phrase" (recovery phrase)?',
        options: [
          'A password to encrypt blockchain data',
          '12–24 words that can regenerate your entire wallet and private keys',
          'A code received by SMS for 2FA',
          'A promotional code for crypto exchanges'
        ],
        correctIndex: 1,
        explanation: 'The seed phrase derives all wallet keys. Anyone who has it owns ALL your crypto — protect it offline.',
      ),
      const QuizQuestion(
        question: 'What is "crypto dusting"?',
        options: [
          'Mining crypto using minimal electricity',
          'Sending tiny amounts of crypto to wallets to track and de-anonymise owners',
          'Cleaning up old blockchain transactions',
          'A method to reduce transaction fees'
        ],
        correctIndex: 1,
        explanation: 'Dusting attacks send microscopic amounts to wallets, then analyse the transaction graph to reveal identities.',
      ),
      const QuizQuestion(
        question: 'What does "DYOR" mean in the crypto community?',
        options: [
          'Deploy Your Own Resources',
          'Do Your Own Research',
          'Diversify Your Online Returns',
          'Delete Your Old Records'
        ],
        correctIndex: 1,
        explanation: 'DYOR warns investors to research projects independently rather than trusting influencers or social media hype.',
      ),
      const QuizQuestion(
        question: 'What is a smart contract vulnerability called a "re-entrancy attack"?',
        options: [
          'Repeatedly entering a building\'s access system',
          'A bug where a malicious contract repeatedly calls back into a vulnerable contract before balance updates',
          'Logging into an exchange account multiple times',
          'A brute-force attack on wallet passwords'
        ],
        correctIndex: 1,
        explanation: 'Re-entrancy (like the DAO hack) drains ETH by recursively calling withdraw() before the balance is decremented.',
      ),
      const QuizQuestion(
        question: 'What should you ALWAYS verify before sending cryptocurrency?',
        options: [
          'The sender\'s social media profile',
          'The full wallet address character by character — clipboard malware can swap addresses',
          'The current coin price on an exchange',
          'The transaction\'s estimated profit'
        ],
        correctIndex: 1,
        explanation: 'Address-swapping malware replaces copied wallet addresses. Always verify the FULL address before sending — crypto is irreversible.',
      ),
      const QuizQuestion(
        question: 'What is "cryptojacking"?',
        options: [
          'Stealing someone\'s physical hardware wallet',
          'Secretly using a victim\'s device resources to mine cryptocurrency without consent',
          'Hacking a crypto exchange database',
          'Forking a blockchain project illegally'
        ],
        correctIndex: 1,
        explanation: 'Cryptojacking scripts (often via browser or malware) hijack CPU/GPU cycles to mine coins for the attacker.',
      ),
    ],
  ),
];
