# vue-lsp-provider

this is a nix flake for the sole purpose of providing a package for the [@vue/language-server](https://www.npmjs.com/package/@vue/language-server) project.

the existing package in nixpkgs works to run the language server binary, but it doesn't work with `vtsls` vua `globalPlugins`, so I've made a very boilerplate package that only does `npm install @vue/language-server`, and provides the `node_modules` directory to be used as necessary
