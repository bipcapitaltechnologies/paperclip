/// <reference types="vite/client" />

declare const __PAPERCLIP_BUILD_COMMIT__: string | null;

interface ImportMetaEnv {
  /** Terms URL shown beside feedback controls; hidden when unset. */
  readonly VITE_FEEDBACK_TERMS_URL?: string;
  /** Privacy policy URL shown in the Google Workspace connect dialog; hidden when unset. */
  readonly VITE_PRIVACY_POLICY_URL?: string;
}
