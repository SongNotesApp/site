/// The "how it fits" diagram, inline SVG in the theme colours.
library;

const fitDiagram = '''
<svg viewBox="0 -34 880 364" role="img" aria-labelledby="fit-title fit-desc" xmlns="http://www.w3.org/2000/svg">
  <title id="fit-title">How the SongNotes apps fit together</title>
  <desc id="fit-desc">Stage apps such as the drum machine stream audio to the controller. The controller mixes and records. The monitor listens and records takes. Collab runs underneath, joining them in one session.</desc>
  <defs>
    <linearGradient id="fit-g" x1="0" y1="0" x2="1" y2="0">
      <stop offset="0" stop-color="#00C8A0"/><stop offset="1" stop-color="#0A5FD0"/>
    </linearGradient>
    <marker id="fit-a" viewBox="0 0 10 10" refX="8" refY="5" markerWidth="7" markerHeight="7" orient="auto">
      <path d="M0 0 L10 5 L0 10 z" fill="#00C8A0"/>
    </marker>
  </defs>
  <g font-family="Inter, system-ui, sans-serif" text-anchor="middle">
    <rect x="10" y="20" width="230" height="170" rx="12" fill="#141B2A" stroke="#2C3854" stroke-width="2"/>
    <text x="125" y="52" fill="#FFFFFF" font-size="20" font-weight="700">Stage apps</text>
    <text x="125" y="78" fill="#A8B6CC" font-size="15">Drum machine</text>
    <text x="125" y="102" fill="#A8B6CC" font-size="15">and any app that</text>
    <text x="125" y="126" fill="#A8B6CC" font-size="15">streams audio</text>
    <rect x="95" y="144" width="26" height="26" rx="5" fill="#FF1070"/>
    <rect x="129" y="144" width="26" height="26" rx="5" fill="#FFE600"/>

    <rect x="320" y="20" width="240" height="170" rx="12" fill="#141B2A" stroke="#00C8A0" stroke-width="2"/>
    <text x="440" y="52" fill="#FFFFFF" font-size="20" font-weight="700">Controller</text>
    <text x="440" y="78" fill="#A8B6CC" font-size="15">Patch bay and mixer.</text>
    <text x="440" y="102" fill="#A8B6CC" font-size="15">Records the master</text>
    <text x="440" y="126" fill="#A8B6CC" font-size="15">and every stem.</text>
    <rect x="410" y="144" width="12" height="26" rx="3" fill="#00C8A0"/>
    <rect x="430" y="150" width="12" height="20" rx="3" fill="#00C8A0"/>
    <rect x="450" y="138" width="12" height="32" rx="3" fill="#00C8A0"/>

    <rect x="640" y="20" width="230" height="170" rx="12" fill="#141B2A" stroke="#2C3854" stroke-width="2"/>
    <text x="755" y="52" fill="#FFFFFF" font-size="20" font-weight="700">Monitor</text>
    <text x="755" y="78" fill="#A8B6CC" font-size="15">Listens to the inputs.</text>
    <text x="755" y="102" fill="#A8B6CC" font-size="15">Records takes on</text>
    <text x="755" y="126" fill="#A8B6CC" font-size="15">the bar.</text>
    <circle cx="755" cy="158" r="12" fill="#FF1070"/>

    <path d="M242 105 H316" stroke="#00C8A0" stroke-width="3" fill="none" marker-end="url(#fit-a)"/>
    <path d="M125 18 V-8 H755 V16" stroke="#00C8A0" stroke-width="3" fill="none" marker-end="url(#fit-a)"/>
    <text x="279" y="92" fill="#A8B6CC" font-size="13">stream</text>
    <text x="440" y="-16" fill="#A8B6CC" font-size="13">the monitor listens to the same streams</text>

    <rect x="10" y="236" width="860" height="74" rx="12" fill="#0B4A3C" stroke="url(#fit-g)" stroke-width="3"/>
    <text x="440" y="268" fill="#FFFFFF" font-size="20" font-weight="700">Collab</text>
    <text x="440" y="294" fill="#FFFFFF" font-size="15">Projects, people, roles, chat and talkback, and the shared transport.</text>
    <path d="M125 192 V234 M440 192 V234 M755 192 V234" stroke="#2C3854" stroke-width="3" stroke-dasharray="4 5" fill="none"/>
  </g>
</svg>
''';
