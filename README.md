# CommonGround

A lightweight Gemini app that turns rough notes, voice recordings, photos, and document stacks into a structured action brief. For current traffic, weather, news, or local details, Gemini can use Google Search and the app shows returned citations separately.

![CommonGround showing a structured sample action brief](screenshots/commonground-action-brief.jpg)

This screenshot shows the working sample mode. Live current information requires a Gemini API key.

## Run locally

Node.js is required. The easiest option is to double-click **Start CommonGround.bat**. It starts the local web server and opens the app. Keep the minimized server window open while you use the site.

Or, from this folder, start the included local web server yourself:

```powershell
node server.js
```

Then open [http://localhost:8010](http://localhost:8010).

## Deploy to Cloud Run

The included `Dockerfile` listens on Cloud Run's injected `PORT` and serves the static site. With Google Cloud CLI installed and authenticated, choose the Google Cloud project that should own the service and run:

```powershell
gcloud config set project YOUR_PROJECT_ID
gcloud run deploy commonground --source . --region us-central1 --allow-unauthenticated
```

Cloud Run returns the HTTPS service URL when deployment finishes. This creates a public service and may incur charges depending on project settings and usage. Do not deploy an API key in the image or repository. Visitors can enter their own Gemini key in the app's Settings; without one, text-only sample mode is available.

To publish the source, create a **public** GitHub repository and push this folder's `main` branch. Do not commit personal API keys or `.env` files.

Without a key, the app runs in sample mode for text-only examples. For live Gemini analysis, choose the settings icon, paste a Gemini API key from [Google AI Studio](https://aistudio.google.com/app/apikey), and save it on this device. The app calls the Gemini Interactions API directly from your browser when you submit a request.

The brief supports text, one voice/audio recording, one video, photos, PDF and Office documents, and plain text files (up to five attachments and 14 MB combined in this browser prototype). Voice recording uses the browser microphone after you press **Record voice**. Check the sharing notice before submitting: the message and chosen files are sent to Google, and Google Search may be used for current information. Returned web citations appear under **Live sources**. If none appear, current details are not verified.

## Privacy and deployment

The API key is stored in this browser's local storage. Files remain in page memory until submission and are not saved by this app. Submitted content goes to Google Gemini for processing. This setup is suitable for a personal prototype. For a public deployment, move Gemini requests behind a server you control so visitors' API keys are not exposed in client-side storage and you can add abuse controls and a clear data-retention policy.

The guidance can be wrong or incomplete and is not a verified medical or emergency service. It does not diagnose, change treatment, dispatch help, or replace advice from a qualified local professional. For immediate danger, contact local emergency services directly. Check high-stakes facts against cited source material and a responsible human before acting.
