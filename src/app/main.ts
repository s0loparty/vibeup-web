import { configureEcho } from '@laravel/echo-vue';
import { VueQueryPlugin } from '@tanstack/vue-query';
import { createPinia } from 'pinia';
import { createApp } from 'vue';

import '@/assets/css/app.css';
import '@/assets/css/tw.css';
import 'vue-sonner/style.css';

// Initialize API client (sets up axios interceptors for auth tokens)
import './client/api';

import App from './App.vue';
import router from './router';

import '@fontsource/roboto';

configureEcho({
	broadcaster: 'reverb',
	key: import.meta.env.VITE_REVERB_APP_KEY,
	wsHost: import.meta.env.VITE_REVERB_HOST,
	wsPort: import.meta.env.VITE_REVERB_PORT,
	wssPort: import.meta.env.VITE_REVERB_PORT,
	forceTLS: (import.meta.env.VITE_REVERB_SCHEME ?? 'https') === 'https',
	enabledTransports: ['ws', 'wss'],

	authEndpoint: 'http://localhost:80/broadcasting/auth',
});

const app = createApp(App);

app.use(createPinia());
app.use(router);
app.use(VueQueryPlugin);

app.mount('#app');
