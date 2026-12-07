:root {
  --chat--color-primary: #8fa043;
  --chat--color-primary-shade-50: #7c8c36;
  --chat--color-primary-shade-100: #6a782d;
  --chat--color-secondary: #b0bf5f;
  --chat--color-secondary-shade-50: #9cab4f;
  --chat--color-white: #ffffff;
  --chat--color-light: #f6f8ef;
  --chat--color-light-shade-50: #e9eedb;
  --chat--color-light-shade-100: #d9e1c3;
  --chat--color-medium: #c9d1b4;
  --chat--color-dark: #2f3a1f;
  --chat--color-typing: #6a782d;
  --chat--font-family: "Segoe UI", Roboto, Arial, sans-serif;
  --chat--border-radius: 14px;
  --chat--header--background: #ffffff;
  --chat--header--color: #2f3a1f;
  --chat--header--border-bottom: 3px solid #b0bf5f;
  --chat--heading--font-size: 1.35em;
  --chat--subtitle--font-size: 0.9em;
  --chat--message--bot--background: #ffffff;
  --chat--message--bot--color: #2f3a1f;
  --chat--message--bot--border: 1px solid #d9e1c3;
  --chat--message--user--background: #8fa043;
  --chat--message--user--color: #ffffff;
  --chat--toggle--background: #8fa043;
  --chat--toggle--hover--background: #7c8c36;
  --chat--input--border-active: 1px solid #8fa043;
}
body { background: #f6f8ef; }
.chat-header { padding-top: 92px !important; position: relative; }
.chat-header::before {
  content: "";
  position: absolute;
  top: 18px;
  left: 50%;
  transform: translateX(-50%);
  width: 200px;
  height: 73px;
  background: url("data:image/png;base64,__LOGO__") center / contain no-repeat;
}
.chat-header h1, .chat-header p { text-align: center; }
.chat-layout { max-width: 760px; margin: 0 auto; box-shadow: 0 6px 30px rgba(47, 58, 31, 0.12); }
