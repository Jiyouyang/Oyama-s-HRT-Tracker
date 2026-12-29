/// <reference types="vite/client" />

interface ImportMetaEnv {
    readonly VITE_DISABLE_AVATARS?: string;
    readonly VITE_API_ORIGIN?: string;
}

interface ImportMeta {
    readonly env: ImportMetaEnv;
}
