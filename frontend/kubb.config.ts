import { adapterOas } from '@kubb/adapter-oas'
import { pluginFetch } from '@kubb/plugin-fetch'
import { pluginReactQuery } from '@kubb/plugin-react-query'
import { pluginTs } from '@kubb/plugin-ts'
import { defineConfig } from 'kubb/config'

export default defineConfig({
  input: '../api/tsp-output/schema/openapi.yaml',
  output: { path: './src/gen', clean: true },
  adapter: adapterOas(),
  plugins: [
    pluginTs(),
    pluginFetch({ baseURL: '/api' }),
    pluginReactQuery({ client: 'fetch' }),
  ],
})
