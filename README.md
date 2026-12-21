# AI Skill for Great SaaS Motion Videos

Use **SaaS Motion Studio** with Codex to turn a software walkthrough into an animated product demo, launch video or installation guide in **Adobe After Effects**.

<p align="center">
  <img src="assets/previews/connections.gif" width="768" alt="Eight parallel download paths fill and join into one file, Orbit.zip">
</p>

Start with the product story, review a storyboard and motion test, then build an editable film. The workflow grew out of the [WillDM](https://github.com/unfocusedblender-dev/WillDM) launch video.

## Download the editable 4K After Effects template

[Download the After Effects project with assets](https://github.com/unfocusedblender-dev/ai-skill-for-saas-motion-videos/releases/download/v1.0.0/WillDM-Template.zip)

Extract the full ZIP and open **WillDM-Template.aep** in After Effects 2027. The 4K, 60 fps project runs 1 minute 52 seconds. It includes editable UI controls, animation, camera moves, original music, narration text and subtitles. Supply your own voice recording and sound effects. See START-HERE.txt for customization tips. You can use the template independently of Codex.

## More motion from WillDM

<p align="center">
  <img src="assets/previews/files.gif" width="48%" alt="The words One file reveal a ZIP archive surrounded by other file types">
  <img src="assets/previews/priority.gif" width="48%" alt="A priority change moves Orbit.zip up the queue, then a clock flips to 22:00">
</p>

## Install

With Git and Codex installed, run this in PowerShell.

```powershell
git clone https://github.com/unfocusedblender-dev/ai-skill-for-saas-motion-videos.git "$HOME/.codex/skills/saas-motion-studio"
```

Alternatively, extract the [release ZIP](https://github.com/unfocusedblender-dev/ai-skill-for-saas-motion-videos/releases/latest) into your Codex skills directory. Check that `saas-motion-studio/SKILL.md` sits directly inside it. If you use a custom CODEX_HOME, use its skills directory. Start a new Codex session.

## Try it

> Use $saas-motion-studio to create a 60-second launch film for my app. Ask me about my audience, brand, product access and audio. Show me the storyboard, motion test and text draft before the full render.

The skill asks about ElevenLabs, supplied music and sound effects, permission to search online, and any unique direction. Delegate optional choices or request approval at a particular stage.

## What you need

- Codex for the workflow and Adobe After Effects for editable project production. The reference project was built with After Effects 2027 on Windows.
- PowerShell, FFmpeg and FFprobe for the optional review helper.
- Your own product assets and any required voice, music and sound licenses. ElevenLabs is optional.

## Review a render

```powershell
./scripts/review.ps1 -Video ./launch.mp4 -OutDir ./review-01
```

Use a new or empty output folder. The script creates a stream report, decode log and indexed contact sheets at four samples per second. Watch the film at normal speed too.

## Included

- [Production workflow](SKILL.md)
- [Motion direction and review guide](references/direction.md)
- [After Effects reference source](references/WillDM-Final.jsx.txt)

The archived JSX illustrates the original animation techniques. It depends on unbundled assets and contains automatic project save and render commands. Read it as a reference. The film, audio, logos, accounts and Adobe software are not included.
