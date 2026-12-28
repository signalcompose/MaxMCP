# Changelog

All notable changes to MaxMCP will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.2.1](https://github.com/signalcompose/MaxMCP/compare/v1.2.0...v1.2.1) (2026-12-28)


### Bug Fixes

* **build:** bundle the OpenSSL that libwebsockets links to ([fc25e3b](https://github.com/signalcompose/MaxMCP/commit/fc25e3b412bed2a1704f5b4baddde43046fddef0)), closes [#94](https://github.com/signalcompose/MaxMCP/issues/94)
* **package:** align macOS requirement and signing docs ([b80b1a4](https://github.com/signalcompose/MaxMCP/commit/b80b1a4d8daa9d4647b1579cd4ad8c1d21178aa3)), closes [#94](https://github.com/signalcompose/MaxMCP/issues/94)
* **package:** correct bridge file list and signed release steps ([384143f](https://github.com/signalcompose/MaxMCP/commit/384143f6a6bac9e51c9b0d86a85f994d929044e8)), closes [#94](https://github.com/signalcompose/MaxMCP/issues/94)
* **package:** drop os.platform array that blocked external loading ([bc4ea37](https://github.com/signalcompose/MaxMCP/commit/bc4ea37db9e165fe85464ad86bcca16877d51e7c))
* **package:** prepare MaxMCP for Package Manager submission ([ce35def](https://github.com/signalcompose/MaxMCP/commit/ce35defcba7c25c2ee1542690cb36fdd084b7a35))
* **package:** require macOS 26.0 ([e726394](https://github.com/signalcompose/MaxMCP/commit/e726394371f44ba96410db5b5821848d2108abf8)), closes [#94](https://github.com/signalcompose/MaxMCP/issues/94)
* **package:** stop signing when the identity is ambiguous ([e684863](https://github.com/signalcompose/MaxMCP/commit/e68486306ef1f2091a7264a611cd004d4db44d1f)), closes [#94](https://github.com/signalcompose/MaxMCP/issues/94)
* **package:** sync CFBundleIdentifier with codesign identifier ([6d346b1](https://github.com/signalcompose/MaxMCP/commit/6d346b13af90ea4c2888a9064ec66d7531e60d79))
* **release:** let Release Please read its config file ([1317d91](https://github.com/signalcompose/MaxMCP/commit/1317d91a1649b7bb20ab73e0b46355dada56b949)), closes [#94](https://github.com/signalcompose/MaxMCP/issues/94)
* **server:** report the released version in serverInfo ([def0570](https://github.com/signalcompose/MaxMCP/commit/def0570700a7f4029b75079f6fa3b968cd9d17a3))
* **server:** restrict WebSocket server to local non-browser clients ([d4a0a11](https://github.com/signalcompose/MaxMCP/commit/d4a0a11b9bb7833ae71edc308f2cb9fc0f83433b))
* **server:** restrict WebSocket server to local non-browser clients ([5f68a9d](https://github.com/signalcompose/MaxMCP/commit/5f68a9db4c1e338be8d7581f0dcfec7c9154b4eb))

## [1.2.0](https://github.com/signalcompose/maxmcp/compare/v1.1.0...v1.2.0) (2026-06-05)


### Features

* **tools:** add align_objects MCP tool for aligning/distributing object groups ([197d165](https://github.com/signalcompose/maxmcp/commit/197d165c6258365e7c03309d42732bff42956052))
* **tools:** add align_objects MCP tool for aligning/distributing object groups ([d314723](https://github.com/signalcompose/maxmcp/commit/d31472354d25191eaf60989a313d8dd277fb5543)), closes [#76](https://github.com/signalcompose/maxmcp/issues/76)
* **tools:** add geometry/connections modes to get_patchlines ([55f3fe9](https://github.com/signalcompose/maxmcp/commit/55f3fe9b9dbee68c1f83b74095029432e52a65fa))
* **tools:** add geometry/connections modes to get_patchlines ([3541c1a](https://github.com/signalcompose/maxmcp/commit/3541c1ae44a9a60dc969b5eb5b95db5ed1b77cb5))
* **tools:** add get_io_position MCP tool for inlet/outlet pixel positions ([f1afa54](https://github.com/signalcompose/maxmcp/commit/f1afa54fc351ae1ca21aa2ef3f6b33befb985f33))
* **tools:** add get_io_position MCP tool for inlet/outlet pixel positions ([4574484](https://github.com/signalcompose/maxmcp/commit/4574484049604ec668f049d5edb79826842209fe))
* **tools:** add layout/identity modes to get_objects_in_patch ([4f86b68](https://github.com/signalcompose/maxmcp/commit/4f86b68688524ed26d455a024fcfd7baa959fd86))
* **tools:** add layout/identity modes to get_objects_in_patch ([1a095af](https://github.com/signalcompose/maxmcp/commit/1a095af4f2cc4611a72035786010cb1e996c15a3))
* **tools:** add near_x/near_y to get_avoid_rect_position ([#72](https://github.com/signalcompose/maxmcp/issues/72)) ([6289dde](https://github.com/signalcompose/maxmcp/commit/6289ddee41fe587edce558ffaf04ce61be4298d5))
* **tools:** add near_x/near_y to get_avoid_rect_position ([#72](https://github.com/signalcompose/maxmcp/issues/72)) ([570116c](https://github.com/signalcompose/maxmcp/commit/570116c295dddacdfaf18930a2de120169a6f7bf))
* **tools:** add suggest_alignment MCP tool (Issue [#76](https://github.com/signalcompose/maxmcp/issues/76) Step 4) ([3e14710](https://github.com/signalcompose/maxmcp/commit/3e1471058493ac6e47e873a21b7762366f5d222f))
* **tools:** add suggest_alignment MCP tool for nub-aligned patching_rect ([ef8084a](https://github.com/signalcompose/maxmcp/commit/ef8084a6d78d0e511fdabd3798e9f8a636960a25)), closes [#76](https://github.com/signalcompose/maxmcp/issues/76)
* **tools:** add validate_layout tool and geometry primitives ([a13dfc5](https://github.com/signalcompose/maxmcp/commit/a13dfc5bb3177d0a3753bbf59a7952006365fe4e))
* **tools:** add validate_layout tool and geometry primitives ([e2ba9d4](https://github.com/signalcompose/maxmcp/commit/e2ba9d42fed3e0c602d34da8613ebdc35b9fa07c)), closes [#76](https://github.com/signalcompose/maxmcp/issues/76)


### Bug Fixes

* **tools:** add JSON Schema type constraints to add_max_object params ([be7f9d3](https://github.com/signalcompose/maxmcp/commit/be7f9d318fd58d3c4f280f8064c0f0c22e1bc442))
* **tools:** add JSON Schema type constraints to add_max_object params ([ba1a4d0](https://github.com/signalcompose/maxmcp/commit/ba1a4d0490ef4a9e6b27f44de6eacc177a7512b0))
* **tools:** add oneOf type constraint to set_object_attribute value param ([857788e](https://github.com/signalcompose/maxmcp/commit/857788ed05fb4b6ffc7e5d3ee529e01c287e6d06))
* **tools:** add oneOf type constraint to set_object_attribute value param ([1d5d06e](https://github.com/signalcompose/maxmcp/commit/1d5d06e10637a71d54919a22795c7044d85c8d61))

## [1.1.0](https://github.com/signalcompose/maxmcp/compare/v1.0.2...v1.1.0) (2026-03-04)


### Features

* **max-resources:** add argument support for subcommands ([11933c7](https://github.com/signalcompose/maxmcp/commit/11933c7f5474bdbdc6e453c713a35c1e2468b0ef))
* **plugin:** add Claude Code plugin marketplace for patch guidelines ([116f0ac](https://github.com/signalcompose/maxmcp/commit/116f0ac64ab22d502d9671c12f0218a72d6859f0))
* **plugin:** add Claude Code plugin marketplace for patch guidelines ([a4cfbdd](https://github.com/signalcompose/maxmcp/commit/a4cfbdd7542b4372ba2f8b708c7092977acf803d))
* **plugin:** add Claude Code plugin with patch-guidelines and max-resources skills ([cae5505](https://github.com/signalcompose/maxmcp/commit/cae5505bfbb0cd7f2eca37df1ed1a6d5029aa823))
* **plugin:** add max-resources skill for Max.app resource access ([bd24736](https://github.com/signalcompose/maxmcp/commit/bd24736b7d9cbac69dba2979f4e69c0868615033))
* **tools:** add tool_common infrastructure and patch_helpers ([1c44d32](https://github.com/signalcompose/maxmcp/commit/1c44d325a6e1dcd33a8145a5223d386468f0d1f8))
* **tools:** enhance object tools and add patchline management ([#55](https://github.com/signalcompose/maxmcp/issues/55)) ([8d30629](https://github.com/signalcompose/maxmcp/commit/8d306290ee286d17b3d5e1ac3988261d5c619fa6))
* **tools:** extract connection operation tools ([4459ec7](https://github.com/signalcompose/maxmcp/commit/4459ec7b2779ae122f8c57fd494c7b69cd1f8979))
* **tools:** extract hierarchy tools ([6f65af0](https://github.com/signalcompose/maxmcp/commit/6f65af04ca595afbb265eac476f0815f85b2bf7b))
* **tools:** extract object operation tools ([0e841d4](https://github.com/signalcompose/maxmcp/commit/0e841d44635594ad5ab9452e0879dc8fd812feed))
* **tools:** extract patch management tools ([8d1365a](https://github.com/signalcompose/maxmcp/commit/8d1365a9aef3d7c60fe107ee0fa8996e8a21b804))
* **tools:** extract patch state and undo tools ([71779e9](https://github.com/signalcompose/maxmcp/commit/71779e97ef89e41233cb56a9f1f89de12a3e2c46))
* **tools:** extract utility tools ([e79c59b](https://github.com/signalcompose/maxmcp/commit/e79c59bb203b6a0e4b1fe83613d5a4d09121bab0))


### Bug Fixes

* **max-resources:** improve error handling in shell scripts ([4b128f5](https://github.com/signalcompose/maxmcp/commit/4b128f51d2824f01dac6b053657f9b04ac84a9b5))
* **max-resources:** improve error handling in shell scripts ([84d3965](https://github.com/signalcompose/maxmcp/commit/84d39656bafbeac9949179b843b3ac187d97148e))
* **plugin:** address PR review issues in shell scripts ([c9eb611](https://github.com/signalcompose/maxmcp/commit/c9eb611d347d9da43291d55e1eabc037f99ebfb5))
* **release:** sync package-info.json version with Release Please ([5ae4f88](https://github.com/signalcompose/maxmcp/commit/5ae4f88a6c1fa52a365ad945d8803fb4e7d4cb16))
* **test:** add MAXMCP_TEST_MODE guard to patch_helpers.cpp ([fd3365c](https://github.com/signalcompose/maxmcp/commit/fd3365c1cf745bc6558a87654e85a8c147916e9f)), closes [#42](https://github.com/signalcompose/maxmcp/issues/42)
* **tools:** add explicit test mode handling for StateTools ([90c1499](https://github.com/signalcompose/maxmcp/commit/90c149988276e5157988d0082208454f55dd3d23))
* **tools:** address PR review issues ([0d22b1f](https://github.com/signalcompose/maxmcp/commit/0d22b1f58c1cd18d7f41a4b11424b445d8c15128))
* **tools:** convert fire-and-forget to DeferredResult wait pattern ([eaa9f37](https://github.com/signalcompose/maxmcp/commit/eaa9f37544ef0c0912570108ad43ca3a617fc98f))
* **tools:** distinguish integer and float types in object argument serialization ([8dbf114](https://github.com/signalcompose/maxmcp/commit/8dbf1146a501644e4273584f97735e09934f1070))
* **tools:** improve error handling and fix documentation inconsistencies ([334b9ea](https://github.com/signalcompose/maxmcp/commit/334b9ea23225f6801e0701468f74a093dcdc7c9f))
* **tools:** set dirty flag after MCP patch modifications ([ee378f6](https://github.com/signalcompose/maxmcp/commit/ee378f6d69ef292e883de4172a108973851269f7)), closes [#39](https://github.com/signalcompose/maxmcp/issues/39)
* **tools:** use correct Max SDK public APIs ([233915a](https://github.com/signalcompose/maxmcp/commit/233915af112e467b46f301c44634ffcfbc200408))
* **tools:** use newobject_fromboxtext for object creation and detect jpatcher ([1ed93b8](https://github.com/signalcompose/maxmcp/commit/1ed93b8fbc818e98eb335f2a0130074ab2f6ed89)), closes [#38](https://github.com/signalcompose/maxmcp/issues/38) [#40](https://github.com/signalcompose/maxmcp/issues/40)

## [1.0.2](https://github.com/signalcompose/maxmcp/compare/v1.0.1...v1.0.2) (2026-01-22)


### Bug Fixes

* **build:** dynamically detect dylib paths for bundling ([#27](https://github.com/signalcompose/maxmcp/issues/27)) ([95ff7c0](https://github.com/signalcompose/maxmcp/commit/95ff7c0a9b56c7917d0f8c73a59ef0f56c0d3704))
* **ci:** add Max SDK clone step to release-assets workflow ([#25](https://github.com/signalcompose/maxmcp/issues/25)) ([283245e](https://github.com/signalcompose/maxmcp/commit/283245e79c897614ee298a6f0de5872dc9a55b27))

## [1.0.1](https://github.com/signalcompose/maxmcp/compare/v1.0.0...v1.0.1) (2026-01-22)


### Bug Fixes

* **ci:** trigger release-assets workflow via workflow_dispatch ([#23](https://github.com/signalcompose/maxmcp/issues/23)) ([1c8da3d](https://github.com/signalcompose/maxmcp/commit/1c8da3d69670267e60dd54caac80a291df8abc69))

## 1.0.0 (2026-01-22)


### Features

* add comprehensive test/lint/CI infrastructure ([1de4985](https://github.com/signalcompose/maxmcp/commit/1de4985e6c571e7f45b257bbb4c3eb40a0bb8abc))
* add comprehensive test/lint/CI infrastructure ([cddaa37](https://github.com/signalcompose/maxmcp/commit/cddaa376b7379487815ba04c44b0f16e6f60a4f6))
* add pre-commit hook for local lint/format checks ([48ee7a7](https://github.com/signalcompose/maxmcp/commit/48ee7a759638f4b4393a7f19443290af3e35dedd))
* **bridge:** implement WebSocket MCP bridge with pkg bundling ([9ec1a9b](https://github.com/signalcompose/maxmcp/commit/9ec1a9be4dfd843a9d9168ca72c25c99e31a82a5))
* **bridge:** implement WebSocket MCP bridge with pkg bundling ([d96efd4](https://github.com/signalcompose/maxmcp/commit/d96efd4390cdc52946692f803a5f6f4cb64c4ccb))
* **client:** add [@alias](https://github.com/alias) and [@group](https://github.com/group) attributes to maxmcp object ([c77c549](https://github.com/signalcompose/maxmcp/commit/c77c5494bac9eb4174a3f4218a5078d8a786874b))
* **client:** add [@alias](https://github.com/alias) and [@group](https://github.com/group) attributes to maxmcp object ([0a62abd](https://github.com/signalcompose/maxmcp/commit/0a62abde58fa315d2098318aa84518b260720bd5))
* **client:** implement maxmcp client and patch registry ([1330e1a](https://github.com/signalcompose/maxmcp/commit/1330e1a7627285c509d26164850b4a23ea17391a))
* **client:** implement maxmcp client and patch registry ([add20e2](https://github.com/signalcompose/maxmcp/commit/add20e22cbbc81e6e6bde39a2220d0258c61525c))
* **client:** implement maxmcp client and patch registry (Task 1.4) ([2801073](https://github.com/signalcompose/maxmcp/commit/280107324c60bdc0b13711f8a3d0fc9eff680256))
* **client:** implement maxmcp client and patch registry (Task 1.4) ([4f4a20b](https://github.com/signalcompose/maxmcp/commit/4f4a20b89b94621aeda01c530325b1a5de787203))
* **core:** implement auto-generated patch IDs (Task 2.1) ([fafb7d0](https://github.com/signalcompose/maxmcp/commit/fafb7d0457b58520fc5e2186ea9616ba3d7a02fd))
* **core:** implement auto-generated patch IDs (Task 2.1) ([8bc6018](https://github.com/signalcompose/maxmcp/commit/8bc6018c1d02b2743b2249db8d6982b6b0db85ea))
* **core:** implement auto-generated patch IDs (Task 2.1) ([602ccf5](https://github.com/signalcompose/maxmcp/commit/602ccf54097538b36a0483bc3787e22bd6e24095))
* **core:** implement auto-generated patch IDs (Task 2.1) ([3f091ae](https://github.com/signalcompose/maxmcp/commit/3f091aebbc5178ecb3596985f49d87ad8f483a73))
* **core:** implement lifecycle management (Task 2.2) ([09c7c5f](https://github.com/signalcompose/maxmcp/commit/09c7c5f563e955e64c248a7f09f0e396f0f36ba3))
* **core:** implement lifecycle management (Task 2.2) ([f72ae5e](https://github.com/signalcompose/maxmcp/commit/f72ae5e3d17c3ebca3cb157179badfa8988b1e9f))
* **core:** implement lifecycle management (Task 2.2) ([a856af0](https://github.com/signalcompose/maxmcp/commit/a856af0e00df2bb3781acd804427f5e0b074d7ac))
* **core:** implement lifecycle management (Task 2.2) ([37dd2f8](https://github.com/signalcompose/maxmcp/commit/37dd2f8c7b86839dab332be908980b9cd834d7c3))
* **core:** implement unified binary with [@mode](https://github.com/mode) attribute ([d708f5d](https://github.com/signalcompose/maxmcp/commit/d708f5d859379ffd639707477f1df9e0bf67e797))
* **core:** implement unified binary with [@mode](https://github.com/mode) attribute ([bcf4686](https://github.com/signalcompose/maxmcp/commit/bcf468631af12c70d526088a0f39a8206b55bd53))
* **docs:** create maxmcp reference XML documentation ([ead46cf](https://github.com/signalcompose/maxmcp/commit/ead46cfb04a7f6dfd25dc32554fc213c7706c723))
* **docs:** create maxmcp reference XML documentation ([1c6ffeb](https://github.com/signalcompose/maxmcp/commit/1c6ffebd953487e4e8ca617dfc8a12915c2130ee))
* **docs:** create maxmcp reference XML documentation ([f467678](https://github.com/signalcompose/maxmcp/commit/f467678caf1885674801893d401c78f7a7bf51fc))
* **docs:** create maxmcp reference XML documentation ([570aae3](https://github.com/signalcompose/maxmcp/commit/570aae33bf3d500092ca58b8de44b27ab7c4b018))
* **examples:** create 4 interactive example patches ([9d1b7cc](https://github.com/signalcompose/maxmcp/commit/9d1b7cc8aa19ecef9b89f56343a7a68812d0a81c))
* **examples:** create 4 interactive example patches ([c7d117c](https://github.com/signalcompose/maxmcp/commit/c7d117c4312f349144c33233a3792683dd494ec0))
* **examples:** create 4 interactive example patches ([5d8489f](https://github.com/signalcompose/maxmcp/commit/5d8489ffdd736c84d639313f0d18eb3803d46a59))
* **examples:** create 4 interactive example patches ([3f88204](https://github.com/signalcompose/maxmcp/commit/3f882047fd35d792a58f32f8a014af45fe731050))
* **external:** implement minimal MaxMCP external object (Task 1.2) ([d4c4267](https://github.com/signalcompose/maxmcp/commit/d4c4267734ddcab83f5b30ed6cedcda4570891b4))
* **external:** implement minimal MaxMCP external object (Task 1.2) ([9a7433f](https://github.com/signalcompose/maxmcp/commit/9a7433f6ef2cd6ecb9971b59ac164e279821ccf2))
* **external:** implement minimal MaxMCP external object (Task 1.2) ([2e820b9](https://github.com/signalcompose/maxmcp/commit/2e820b9cdafd81c549ec6457cf9069984de85161))
* **external:** implement minimal MaxMCP external object (Task 1.2) ([680526e](https://github.com/signalcompose/maxmcp/commit/680526e8534e8bb26a11d4b0990e52e3dac4bd44))
* **help:** create accessible maxmcp.maxhelp with interactive links ([3775f51](https://github.com/signalcompose/maxmcp/commit/3775f512017c6637a55a8e90948d3a17b750c726))
* **help:** create accessible maxmcp.maxhelp with interactive links ([b5d356a](https://github.com/signalcompose/maxmcp/commit/b5d356ac5ac2967bebee63da3d6cdaa74d898bd3))
* **help:** create accessible maxmcp.maxhelp with interactive links ([828c5c7](https://github.com/signalcompose/maxmcp/commit/828c5c7f6792f1e6a951cd9c18809adde5d2ed45))
* **help:** create accessible maxmcp.maxhelp with interactive links ([55adc35](https://github.com/signalcompose/maxmcp/commit/55adc35f1dd999a3736410000b723b5ed2300807))
* **package:** add Max Package integration with install script ([3179012](https://github.com/signalcompose/maxmcp/commit/3179012ed15e38627743d1d12fcf70759ce61195))
* **package:** add Max Package integration with install script ([7b67c78](https://github.com/signalcompose/maxmcp/commit/7b67c7835b4637209b345e4cda19c78a6c42ccdf))
* **package:** add Max Package Manager icons ([11e8dbc](https://github.com/signalcompose/maxmcp/commit/11e8dbc2db5f982b3c2b9492810479e856804a52))
* **package:** add Max Package Manager icons ([c98a8f2](https://github.com/signalcompose/maxmcp/commit/c98a8f294e7174382a867b2e4f7cb03754d93b28))
* **package:** create Max Package structure for distribution ([e108714](https://github.com/signalcompose/maxmcp/commit/e108714304d0983705d6a7f0d1ee378fe240c978))
* **package:** create Max Package structure for distribution ([5a4075f](https://github.com/signalcompose/maxmcp/commit/5a4075f8314b85f5ca905dd18fb2a6f491419160))
* **package:** create Max Package structure for distribution ([20251e8](https://github.com/signalcompose/maxmcp/commit/20251e8e3b0d727b80f54635b6b73d4cf619c494))
* **package:** create Max Package structure for distribution ([eb37488](https://github.com/signalcompose/maxmcp/commit/eb37488841002d19dafe2a2ace332e6d0cc3959a))
* **package:** update package-info.json with Package Manager metadata ([7388ead](https://github.com/signalcompose/maxmcp/commit/7388ead81dedbd68952b841cd2d5f1104aeb56d6))
* **package:** update package-info.json with Package Manager metadata ([bac6b2a](https://github.com/signalcompose/maxmcp/commit/bac6b2a4772f2af455f9932215c050ac64469c99))
* **phase2:** complete Phase 2 implementation with E2E testing ([c733466](https://github.com/signalcompose/maxmcp/commit/c733466be17879ae5dc4120b8f206ffbb925fe99))
* **phase2:** complete Phase 2 implementation with E2E testing ([6f4b988](https://github.com/signalcompose/maxmcp/commit/6f4b988a04f88677d608a7fe0208fdfd6ca017a4))
* **scripts:** add release preparation script ([5d6da1a](https://github.com/signalcompose/maxmcp/commit/5d6da1a42163e45224c23f88db790aaccc3e2a6a))
* **scripts:** add release preparation script ([7740bcc](https://github.com/signalcompose/maxmcp/commit/7740bcc5f75260bd68b345448e873bb6ab441561))
* **server:** add group filter to list_active_patches tool ([eae970d](https://github.com/signalcompose/maxmcp/commit/eae970d1704507ceacc54e8319c348e848d22a03))
* **server:** add group filter to list_active_patches tool ([cc9e9ee](https://github.com/signalcompose/maxmcp/commit/cc9e9eed98654268b57ee210c4320bf498072a0a))
* **server:** complete Phase 2 E2E WebSocket MCP connection ([0f25426](https://github.com/signalcompose/maxmcp/commit/0f25426b974cefd0b54cecba0edc47304a98ee18))
* **server:** complete Phase 2 E2E WebSocket MCP connection ([6454466](https://github.com/signalcompose/maxmcp/commit/64544668330cfd1cfc0ce6c7f7a01b708e80ff16))
* **server:** implement maxmcp.server with console logging ([5f0d4c2](https://github.com/signalcompose/maxmcp/commit/5f0d4c256a2572aefec7877d760e08adfaa5680e))
* **server:** implement maxmcp.server with console logging ([17d7507](https://github.com/signalcompose/maxmcp/commit/17d750727076316d55417cf8d74406d24a713201))
* **server:** implement maxmcp.server with console logging (Task 1.3) ([10501c1](https://github.com/signalcompose/maxmcp/commit/10501c15ef9493df2568f7e1c3779fe9b0748e21))
* **server:** implement maxmcp.server with console logging (Task 1.3) ([d32021d](https://github.com/signalcompose/maxmcp/commit/d32021d0d19d6d740e80419ba4b76241c141e95e))
* **server:** implement stdio communication for maxmcp.server ([7e04af2](https://github.com/signalcompose/maxmcp/commit/7e04af2dffae61170cdabf03bf0e4d5ab02ffbd1))
* **server:** implement stdio communication for maxmcp.server ([8782fb8](https://github.com/signalcompose/maxmcp/commit/8782fb8048b712509431dc8bef25e485349f6b2f))
* **server:** implement stdio communication for maxmcp.server ([a1f1cb1](https://github.com/signalcompose/maxmcp/commit/a1f1cb18e32591f032c6598655945c6d1baa9b6a))
* **server:** implement stdio communication for maxmcp.server ([1a29a7c](https://github.com/signalcompose/maxmcp/commit/1a29a7cb8c085937e1a92b1a4aeca8383cfebdd1))
* **server:** implement UDP communication for maxmcp.server ([7049384](https://github.com/signalcompose/maxmcp/commit/7049384f89fb4aedd6a62e87be26f4df52c74a3c))
* **server:** implement UDP communication for maxmcp.server ([8b14f0e](https://github.com/signalcompose/maxmcp/commit/8b14f0e5497f50449bb43d924c49892c096efb29))
* **server:** implement WebSocket server for maxmcp.server ([936fa85](https://github.com/signalcompose/maxmcp/commit/936fa85d0ab4025f80fca59c3ab99ac8c241e263))
* **server:** implement WebSocket server for maxmcp.server ([ba94451](https://github.com/signalcompose/maxmcp/commit/ba94451dd563873a8b735f34a556b34dbd48fa99))
* **setup:** implement project structure setup (Task 1.1) ([3da513e](https://github.com/signalcompose/maxmcp/commit/3da513e5095b7b54bc081c829a0bdd34ed0ecfee))
* **setup:** implement project structure setup (Task 1.1) ([ef00677](https://github.com/signalcompose/maxmcp/commit/ef00677537affcf7315bbb3d0338ca3f0b6363a7))
* **setup:** implement project structure setup (Task 1.1) ([7428e55](https://github.com/signalcompose/maxmcp/commit/7428e55205872011ba457a8315e6042e89bc1c38))
* **setup:** implement project structure setup (Task 1.1) ([ba2f944](https://github.com/signalcompose/maxmcp/commit/ba2f944444dc17996c9f47ac6f7c322400d2027a))
* **tools:** implement add_max_object MCP tool ([b5bee37](https://github.com/signalcompose/maxmcp/commit/b5bee37946a4017d4ea71dcf977240c5cc70d322))
* **tools:** implement add_max_object MCP tool ([2d30a91](https://github.com/signalcompose/maxmcp/commit/2d30a911bbbf636b3067725b432cbaebe061c714))
* **tools:** implement add_max_object MCP tool (Task 1.5) ([fc745ac](https://github.com/signalcompose/maxmcp/commit/fc745ac297991c524007725d9813a43f74eb4f20))
* **tools:** implement add_max_object MCP tool (Task 1.5) ([3a0510c](https://github.com/signalcompose/maxmcp/commit/3a0510c4a477b745b2d06ccf2062905a906c38de))
* **tools:** implement connection management tools ([0254227](https://github.com/signalcompose/maxmcp/commit/02542275ccaa9617c701034b82be673619e31d25))
* **tools:** implement connection management tools ([f291384](https://github.com/signalcompose/maxmcp/commit/f2913845758fb0c8b2182a92f62a59fdef53ad06))
* **tools:** implement connection management tools ([ac94771](https://github.com/signalcompose/maxmcp/commit/ac947712de954c8740c3bdaab7c5fb400484ae56))
* **tools:** implement connection management tools ([86732f3](https://github.com/signalcompose/maxmcp/commit/86732f3fb1322c2e874d8d66f3403023411c0704))
* **tools:** implement get_patch_info and get_frontmost_patch ([5c1bf4f](https://github.com/signalcompose/maxmcp/commit/5c1bf4fe6cd2c49e64ada923924822995eb4c432))
* **tools:** implement get_patch_info and get_frontmost_patch ([1d966c3](https://github.com/signalcompose/maxmcp/commit/1d966c3134407d9042943c627918d05e57854c74))
* **tools:** implement get_patch_info and get_frontmost_patch ([7aa7461](https://github.com/signalcompose/maxmcp/commit/7aa746182399af94daa08adf0fdc96ab8011e937))
* **tools:** implement get_patch_info and get_frontmost_patch ([bdcd799](https://github.com/signalcompose/maxmcp/commit/bdcd799718d0f799b50d94fa2d4d029c5bac3da4))
* **tools:** implement object operations tools ([41b0c8a](https://github.com/signalcompose/maxmcp/commit/41b0c8aad5bc840f4612e8aa84dff231c45ab18d))
* **tools:** implement object operations tools ([747fda2](https://github.com/signalcompose/maxmcp/commit/747fda24b57648efbff69110abe7e05fe8409d07))
* **tools:** implement object operations tools ([c0b4387](https://github.com/signalcompose/maxmcp/commit/c0b4387b728efeda19b5b971aa9f6aa4dd0b22c6))
* **tools:** implement object operations tools ([a9fab91](https://github.com/signalcompose/maxmcp/commit/a9fab917b7d3fef2236baeed6739391a1ddc4675))
* **tools:** implement patch information tools ([f9d1b4b](https://github.com/signalcompose/maxmcp/commit/f9d1b4beeea7cc366f9cbf8de3b9a56ba6347c36))
* **tools:** implement patch information tools ([7ec8ccf](https://github.com/signalcompose/maxmcp/commit/7ec8ccfe6091cabe8513c5beaf0f69b020f113c7))
* **tools:** implement patch information tools ([eef5322](https://github.com/signalcompose/maxmcp/commit/eef5322393f2f68d0ac2b402f7d5b1e2b4bc54e4))
* **tools:** implement patch information tools ([98659a1](https://github.com/signalcompose/maxmcp/commit/98659a11939a2cef3439ba2662aa4c69d63b9f95))


### Bug Fixes

* add bootstrap-sha to prevent Release Please version downgrade ([#19](https://github.com/signalcompose/maxmcp/issues/19)) ([ddfdbf9](https://github.com/signalcompose/maxmcp/commit/ddfdbf9fdea38b59c81c64e3f7937ad7823bd5ad))
* add last-release-sha to sync Release Please state ([#15](https://github.com/signalcompose/maxmcp/issues/15)) ([c8d71a6](https://github.com/signalcompose/maxmcp/commit/c8d71a637385149ab5d8bcff4ec3a7d3383e65d7))
* **ci:** skip dylib bundling in CI builds ([c88e6d2](https://github.com/signalcompose/maxmcp/commit/c88e6d2e2c9b80b93aea453b488d9ecc4116d94a))
* **docs:** update commit/PR language rule to English-only ([002457d](https://github.com/signalcompose/maxmcp/commit/002457d6c30342f4fcffa2c7430b5d213e358410))
* enable CI builds with Max SDK and package-lock.json ([2e39bbf](https://github.com/signalcompose/maxmcp/commit/2e39bbff5bfdaa3f82d84b274e6fef8d6ae013a4))
* enable CI builds with Max SDK and package-lock.json ([dd069c3](https://github.com/signalcompose/maxmcp/commit/dd069c3df32e067ad3ec6498e511db825f309c06))
* ensure Max SDK is cloned to correct directory in CI ([dd11531](https://github.com/signalcompose/maxmcp/commit/dd115315f00d2bd166c8134798571bd406b8b590))
* ensure Max SDK is cloned to correct directory in CI ([f963ee9](https://github.com/signalcompose/maxmcp/commit/f963ee931d390749614db0f4224e23b1bab1cd6d))
* escape special characters in object string ([94a1c30](https://github.com/signalcompose/maxmcp/commit/94a1c308787e50fd9712f9f1c26ec2ccf10bb0f3))
* initialize Max SDK submodules in CI ([eb57881](https://github.com/signalcompose/maxmcp/commit/eb578813124605f3a668773852a237449267c8f4))
* initialize Max SDK submodules in CI ([dafea3c](https://github.com/signalcompose/maxmcp/commit/dafea3ca1227846dfaea8b673e69cc63f634d33d))
* **mcp:** resolve MCP protocol format and defer callback memory issues ([a545a93](https://github.com/signalcompose/maxmcp/commit/a545a93ecfdd053fbd19154b74a5d82586222411))
* **mcp:** resolve MCP protocol format and defer callback memory issues ([c19d377](https://github.com/signalcompose/maxmcp/commit/c19d3775400d41a415e959de09aa8acd65a335a2))
* remove recursive symlink in package/MaxMCP/ ([05d396c](https://github.com/signalcompose/maxmcp/commit/05d396c75ce40c2029120a4c0f6fdfe95511d47f))
* remove recursive symlink in package/MaxMCP/ ([6d4b3c0](https://github.com/signalcompose/maxmcp/commit/6d4b3c07db4f3cbbdbffeec0281b5a71cc247211))
* remove recursive symlink in package/MaxMCP/ ([7769c6b](https://github.com/signalcompose/maxmcp/commit/7769c6b3ee2a2c8bca5b4eaf87a680c630986248))
* remove recursive symlink in package/MaxMCP/ ([c882017](https://github.com/signalcompose/maxmcp/commit/c8820172a5239e790a3ec2dc1a985e2a22bcc981))
* reset Release Please manifest to 0.0.0 for fresh start ([#21](https://github.com/signalcompose/maxmcp/issues/21)) ([79500b3](https://github.com/signalcompose/maxmcp/commit/79500b3665e9690345ccb6143a90508863201b90))
* **server:** fix JSON id field type handling in MCP requests ([3280bdb](https://github.com/signalcompose/maxmcp/commit/3280bdb5af1cd6aff783238c04362d7d961497e6))
* **server:** fix JSON id field type handling in MCP requests ([790d4bf](https://github.com/signalcompose/maxmcp/commit/790d4bf06645616639806eec55781163615ce80b))
* **server:** remove duplicate stdin thread and fix package version ([b3ef610](https://github.com/signalcompose/maxmcp/commit/b3ef610dcf2e207ebe66e073e2c0d0400eee0b77))
* **server:** remove duplicate stdin thread and fix package version ([b871bb6](https://github.com/signalcompose/maxmcp/commit/b871bb6fdd19600a60a8fa16479e74bbe32d8e9d))
* **server:** resolve buffer overflow in start_bridge and bundle dylibs ([f90e890](https://github.com/signalcompose/maxmcp/commit/f90e8908cf47f3c3d6878985fdc2198bbbef8129))
* **server:** resolve buffer overflow in start_bridge and bundle dylibs ([6b75e73](https://github.com/signalcompose/maxmcp/commit/6b75e73be180cb81aa37ec322417097964b89008))
* support non-UI object creation with newobj ([6487b0e](https://github.com/signalcompose/maxmcp/commit/6487b0e45083900ac8ceb8cbf5dc0944f8df36fa))
* **tools:** add newline character escape in add_max_object ([#17](https://github.com/signalcompose/maxmcp/issues/17)) ([c6b5f8e](https://github.com/signalcompose/maxmcp/commit/c6b5f8eb9b47264f51c248e3ccdb8844f1aa17a9))
* use FetchContent Google Test instead of find_package ([473689f](https://github.com/signalcompose/maxmcp/commit/473689f37b54201f9f2cb9a9a1aad1d5372af5b6))
* use FetchContent Google Test instead of find_package ([7875020](https://github.com/signalcompose/maxmcp/commit/7875020377af855797a4eba01d1b36a0aa935a15))
* use system GoogleTest instead of FetchContent ([e8932e9](https://github.com/signalcompose/maxmcp/commit/e8932e92f317af6f5eff137789f0e989b855f022))
* use system GoogleTest instead of FetchContent ([105a57e](https://github.com/signalcompose/maxmcp/commit/105a57e5ba6e5ee7ad62df1a46d1df0501dc7b38))
* wrap Max API access in test mode guards ([2e5c0bc](https://github.com/signalcompose/maxmcp/commit/2e5c0bc3366175c740559a577302372d1617500f))
* wrap Max API access in test mode guards ([68fb11f](https://github.com/signalcompose/maxmcp/commit/68fb11ffac681382140fd7d473421debf1386261))
* 非UIオブジェクト作成のためのnewobj対応 ([dff4b77](https://github.com/signalcompose/maxmcp/commit/dff4b777cd47576e47a9df2c984bf21c96dca097))
