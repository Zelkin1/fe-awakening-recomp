# What this project adds to Zakuro and 3dsrecomp

This list separates the code of the project from the code of Zakuro and 3dsrecomp. Paths start at the two folders that the build steps of the README make: `zakuro/` (Zakuro at `80d78be`) and `3dsrecomp/` (3dsrecomp at `9db0d8b`), both with the patches of the project applied. Everything comes from `patches/`. `source/` holds the same files.

## Files the project adds

| File | Lines | What it holds |
|---|---|---|
| `zakuro/crates/zakuro-core/src/game_ui.rs` | 227 | The screen data of Awakening. These are the markers that tell its scenes apart, and the rectangles of the battle panels, the battle buttons, the FE3H banners, and the pieces of the title screen and the world map. |
| `zakuro/crates/zakuro-gpu/shaders/recast.comp` | 109 | The compute shader that makes a depth buffer out of the bytes of a color buffer drawn over the same memory, tiled or in plain rows, see Performance on the GPU. The runtime compiles it with naga. |
| `zakuro/crates/zakuro-gpu/shaders/uncast.comp` | 99 | The compute shader that makes a color buffer, tiled or in plain rows, out of the bytes of a depth buffer drawn over the same memory, the other way from `recast.comp`, see Cutscenes. |
| `zakuro/crates/zakuro-core/src/scenes.rs` | 204 | Finds the scene from the markers that the GPU sees: which scene shows, the end of a battle, the positions of the markers, and the unit selection. |
| `zakuro/crates/zakuro/src/banners.rs` | 276 | Reads the text of the FE3H banners (names, HP, weapon, stats) from the bottom screen. |
| `zakuro/crates/zakuro/src/console.rs` | 100 | The optional console window with the log of Zakuro (Settings, System). |
| `zakuro/crates/zakuro/src/downloads.rs` | 265 | Downloads the tools and the fonts that the launcher needs. It checks each file against its size and its SHA-256 hash before it uses the file. |
| `zakuro/crates/zakuro/src/hdtext/banners.rs` | 295 | The phase, mission and result banners. It fits the lettering with its spacing and draws the glow, the outline or the stone fill again. |
| `zakuro/crates/zakuro/src/hdtext/clean.rs` | 512 | Removes the compression artifacts from the pictures of the game. It runs Real-ESRGAN with a 1x model, keeps the result only where it stays faithful, and adds a light grain to the parchment panels. |
| `zakuro/crates/zakuro/src/hdtext/data.rs` | 482 | The words that the redrawn pictures spell, in each language: banners, inventory labels, title screen and main menu. |
| `zakuro/crates/zakuro/src/hdtext/esrgan.rs` | 424 | Converts a PyTorch `.pth` ESRGAN model into ncnn files, with a small pickle reader for the weights. |
| `zakuro/crates/zakuro/src/hdtext/labels.rs` | 1085 | The labels of the inventory. It takes the letters off their plates, evens the plates and the cells and gives their grain back, and draws the words again with a shadow, a shine or an engraving. |
| `zakuro/crates/zakuro/src/hdtext/mod.rs` | 586 | The build step of the HD text mod. It runs every redraw over the copy of the player and writes the font files and the texture pack. |
| `zakuro/crates/zakuro/src/hdtext/ops.rs` | 771 | Image operations for the redraws: planes, masks, blurs, resizing, labelling and distance transforms. |
| `zakuro/crates/zakuro/src/hdtext/rom.rs` | 163 | Finds textures in the files of the game and reads its message files. |
| `zakuro/crates/zakuro/src/hdtext/sheets.rs` | 400 | Reads and writes the font files of the game. It draws each letter at its natural width from an open font, packs the letters into new sheets, and writes the 4x pictures. |
| `zakuro/crates/zakuro/src/hdtext/text.rs` | 201 | Draws letters and lines from an open font. |
| `zakuro/crates/zakuro/src/hdtext/titles.rs` | 246 | Chapter titles. It fits each line to the place of the original lettering, measures its fill and its glow, and draws them again. |
| `zakuro/crates/zakuro/src/hdtext/words.rs` | 921 | The words of the title screen, its copyright line and the buttons of the main menu, drawn again with their icons kept. |
| `zakuro/crates/zakuro/src/lz.rs` | 182 | LZ11 and LZ13 compression of the files of the game, for the build steps of the mods. |
| `zakuro/crates/zakuro/src/overlays.rs` | 753 | The overlays over the top screen: the scene state, the battle buttons, the bottom screen over the top screen, the battle panels and the FE3H banners. |
| `zakuro/crates/zakuro/src/sounds.rs` | 390 | Reads the sounds that the bottom screen plays when it opens and closes, from the sound archive of the game. |
| `zakuro/crates/zakuro/src/theme.rs` | 463 | The look of the launcher: colors, fonts, window frames, tabs and buttons. |
| `zakuro/crates/zakuro/src/update.rs` | 227 | Update Launcher. It finds the latest release on GitHub, downloads it and puts it in place of the running launcher. |

## Changes inside the files of Zakuro

### `zakuro/crates/zakuro-common/src/hash.rs`

Moved from `zakuro/crates/zakuro-gpu/src/raster/hardware/hasher.rs`, so that zakuro-core can use it too.

Added:

- `const MULTIPLIER`
- `struct QuickHasher`
- `impl QuickHasher`
- `fn QuickHasher::add`
- `impl Hasher for QuickHasher`
- `fn <QuickHasher as Hasher>::write`
- `fn <QuickHasher as Hasher>::finish`
- `fn tests::consecutive_addresses_spread_over_the_buckets`

Changed:

- `code outside any item`
- `type QuickMap`
- `type QuickSet`
- `mod tests`
- `fn tests::hash`

Removed:

- `const K`
- `fn <Quick as Hasher>::finish`
- `fn <Quick as Hasher>::write_u16`
- `fn <Quick as Hasher>::write_u32`
- `fn <Quick as Hasher>::write_u64`
- `fn <Quick as Hasher>::write_u8`
- `fn <Quick as Hasher>::write_usize`
- `fn <Quick as Hasher>::write`
- `fn Quick::add`
- `impl Hasher for Quick`
- `impl Quick`
- `struct Quick`

### `zakuro/crates/zakuro-common/src/lib.rs`

Added:

- `mod hash`

### `zakuro/crates/zakuro-core/examples/boot.rs`

Added:

- `fn frame_and_value`
- `fn mapped_memory`
- `fn print_scenes`

Changed:

- `fn main`
- `code outside any item`

### `zakuro/crates/zakuro-core/src/cheats.rs`

Added:

- `struct CheatSetting`
- `impl CheatSetting`
- `fn CheatSetting::new`
- `fn Cheat::set_value`

Changed:

- `struct Cheat`
- `code outside any item`
- `impl Cheat`
- `fn Cheat::new`
- `fn run`

### `zakuro/crates/zakuro-core/src/enhancements.rs`

Added:

- `const DEFAULT_SOURCE`
- `struct Setting`
- `impl Setting`
- `fn Setting::parse`
- `fn code_with_value`
- `fn cheat_for`
- `fn tests::a_code_says_where_it_came_from`
- `fn tests::a_new_value_rebuilds_the_code`

Changed:

- `code outside any item`
- `struct Enhancement`
- `fn for_title`
- `fn cheats`
- `mod tests`
- `fn tests::a_game_gets_the_enhancements_for_its_build`
- `fn tests::every_listed_code_is_code`

Its imports change too.

### `zakuro/crates/zakuro-core/src/lib.rs`

Added:

- `mod game_ui`
- `mod scenes`
- `const ANY_GAME`
- `impl Config`
- `fn Config::mods_dir`
- `fn Config::enhancements_on`
- `struct Pictures`
- `fn System::set_original`
- `fn System::cursor_on_unit`
- `fn System::talking`
- `fn System::world_map`
- `fn System::forecast`
- `fn System::brief_forecast`
- `fn System::unit_view`
- `fn System::preparations`
- `fn System::unit_selected`
- `fn System::battle_pieces`
- `fn System::battle_banners`
- `fn System::battle_buttons`
- `fn System::battle_ui`
- `fn System::title_pieces`
- `fn System::world_pieces`
- `fn System::marker_spans`
- `fn System::follows_cursor`
- `fn System::pictures`
- `fn System::set_resolution`
- `fn System::bottom_picture`

Changed:

- `code outside any item`
- `struct Config`
- `fn <Config as Default>::default`
- `struct Pacing`
- `struct System`
- `impl System`
- `fn System::new`
- `fn System::step`
- `fn System::end_frame`
- `fn System::pace`
- `fn System::set_framebuffer`

Its imports change too.

### `zakuro/crates/zakuro-core/src/loader.rs`

Changed:

- `fn load`
- `fn swap_recompiled`
- `fn map_code`
- `fn tests::a_game_has_the_enhancements_for_its_build`

### `zakuro/crates/zakuro-core/src/memory/mod.rs`

Changed:

- `struct Memory`
- `struct WriteLog`
- `impl Memory`
- `fn Memory::new`
- `fn Memory::log_writes`
- `fn Memory::stop_logging_writes`

Its imports change too.

### `zakuro/crates/zakuro-core/src/mods.rs`

Added:

- `const MOD_PARTS`
- `const DISABLED`
- `fn enabled`
- `fn set_enabled`
- `fn folders`
- `fn is_mod_folder`
- `fn describe`
- `mod tests`
- `fn tests::mods_in_folders_of_their_own_follow_the_titles`

Changed:

- `code outside any item`
- `fn present`
- `fn exheader`
- `fn code`
- `fn lay`

Removed:

- `fn textures`

Its imports change too.

### `zakuro/crates/zakuro-fs/src/layered.rs`

Added:

- `fn Layered::stacked`
- `fn tests::mods_stack_in_order`

Changed:

- `code outside any item`
- `impl Layered`
- `fn Layered::new`
- `mod tests`

### `zakuro/crates/zakuro-fs/src/lib.rs`

Added:

- `fn Dlc::check_readable`
- `fn addon_tests::dlc_encrypted_inside_is_refused`
- `fn addon_tests::a_game_in_the_clear_but_flagged_as_encrypted_is_read` (from `patches/zakuro-0002-dumps-flagged-encrypted.patch`)

Changed:

- `impl Dlc`
- `fn Dlc::load`
- `fn Dlc::check_readable` (from `patches/zakuro-0002-dumps-flagged-encrypted.patch`: it asks `NcchHeader::readable`)
- `fn Dlc::romfs` (from `patches/zakuro-0002-dumps-flagged-encrypted.patch`)
- `impl Title`
- `fn Title::lay_mods`
- `fn Title::from_image` (from `patches/zakuro-0002-dumps-flagged-encrypted.patch`: it reads a dump flagged as encrypted whose contents are in the clear, and logs it)
- `mod addon_tests`

### `zakuro/crates/zakuro-fs/src/ncch.rs`

From `patches/zakuro-0002-dumps-flagged-encrypted.patch`.

Added:

- `fn NcchHeader::readable`
- `fn NcchHeader::contents_in_the_clear`

### `zakuro/crates/zakuro-gpu/src/backend/gl.rs`

Changed:

- `fn GlPresenter::set_viewport`
- `fn <GlPresenter as Presenter>::present`
- `fn GlOverlay::draw`

Its imports change too.

### `zakuro/crates/zakuro-gpu/src/backend/mod.rs`

Added:

- `const BOTTOM_SCREEN_TEXTURE`
- `impl Viewport`
- `fn Viewport::pixels`
- `struct Piece`
- `struct Rounded`
- `struct Banners`
- `struct BannerSide`
- `struct Ground`
- `fn cut_out`
- `struct PiecePlace`
- `enum Anchor`
- `fn piece_places`
- `fn tests::a_part_is_cut_out_of_its_ground`
- `fn tests::a_piece_is_its_rounded_rectangles`
- `fn tests::the_bottom_screen_goes_over_the_middle_of_the_top_one`
- `fn tests::a_viewport_keeps_its_last_column`

Changed:

- `code outside any item`
- `enum ScreenLayout`
- `fn ScreenLayout::size_f`
- `fn layout`
- `fn place`

### `zakuro/crates/zakuro-gpu/src/backend/vulkan.rs`

Changed:

- `fn VulkanPresenter::record`
- `fn set_viewport`

### `zakuro/crates/zakuro-gpu/src/backend/vulkan_overlay.rs`

Changed:

- `impl OverlayPainter`
- `fn OverlayPainter::upload`
- `fn OverlayPainter::draw`

Its imports change too.

### `zakuro/crates/zakuro-gpu/src/device.rs`

Changed:

- `struct SharedDevice`

### `zakuro/crates/zakuro-gpu/src/interpolation.rs`

Added:

- `type Inputs`
- `const KEPT_VERTICES`
- `struct Between`
- `const TURN`
- `fn toggles`
- `fn vertices_apart`
- `fn halfway`
- `fn Interpolation::reads_new_arrays`
- `fn mix`
- `fn array_offset`
- `const INDEX_OFFSET`
- `fn arrays`
- `fn tests::a_round_step_from_standing_still_and_back_toggles`
- `fn tests::vertices_written_anew_move_halfway`

Changed:

- `code outside any item`
- `const JUMP`
- `struct Drawn`
- `fn nearest`
- `struct Interpolation`
- `impl Interpolation`
- `fn Interpolation::draw`
- `fn Interpolation::frame_done`
- `fn key`
- `mod tests`
- `fn tests::draws_match_the_frame_before_in_order`
- `fn tests::a_shared_uniform_that_jumps_stays_as_the_frame_has_it`
- `fn tests::going_on_as_before_moves_however_fast`
- `fn tests::draws_that_keep_jumping_count_apart`
- `fn tests::draws_drawn_the_other_way_round_match_the_nearest`
- `fn tests::jumps_are_not_drawn_in_between`
- `fn tests::geometry_shaders_are_drawn_as_they_are`
- `fn tests::only_what_places_the_vertices_moves`
- `fn tests::shared_uniforms_move_but_for_round_steps`

Removed:

- `const JUMP_PART`

Its imports change too.

### `zakuro/crates/zakuro-gpu/src/lib.rs`

Added:

- `fn Gpu::set_bloom`
- `fn Gpu::blooms`
- `fn Gpu::set_anisotropy`
- `fn Gpu::anisotropy`
- `fn Gpu::set_markers`
- `fn Gpu::follows_markers`
- `fn Gpu::take_marked`
- `fn Gpu::take_spans`
- `fn Gpu::set_resolution`
- `fn Gpu::native_picture`

Changed:

- `impl Gpu`
- `fn Gpu::texture_copy`
- `fn Gpu::draw`
- `code outside any item`

Its imports change too.

### `zakuro/crates/zakuro-gpu/src/pack.rs`

Added:

- `fn Pack::open_all`

Changed:

- `struct Pack`
- `impl Pack`
- `fn Pack::open`
- `fn Pack::find`
- `struct Config`
- `fn Config::read`
- `fn Config::parse`
- `fn tests::both_hashes_find_pictures`

### `zakuro/crates/zakuro-gpu/src/raster.rs`

Added:

- `fn scissor`
- `const BLIT_VERTICES`
- `const MARKER_VERTICES`
- `struct Marker`
- `impl Marker`
- `const Marker::UNTEXTURED`
- `fn Marker::matches_texture`
- `fn Marker::targets`
- `struct Place`
- `impl Place`
- `fn Place::contains`
- `struct MarkerWatch`
- `impl MarkerWatch`
- `fn MarkerWatch::may_match`
- `fn MarkerWatch::record`
- `fn texture0_size`
- `fn screen_span`
- `fn marker_drawn`
- `const SNAP`
- `fn blit_rect`
- `fn extend_edges`
- `struct ExtendedPicture`
- `struct EdgeCache`
- `impl EdgeCache`
- `const EdgeCache::CAPACITY`
- `fn EdgeCache::extended`
- `fn vertex_inputs`
- `fn draw_inputs`
- `fn cpu_shaded_vertices`
- `fn tests::placed_at`
- `fn tests::a_picture_shown_texel_for_pixel_is_found`
- `fn tests::a_marker_is_found_by_its_texture_and_place`
- `fn tests::the_edges_of_a_picture_are_carried_past_it`
- `fn tests::the_scissor_keeps_a_draw_inside_its_rectangle`
- `fn tests::a_texture_starting_before_a_drawn_buffer_has_its_first_rows_from_memory`
- `fn tests::a_texture_copy_of_drawn_rows_of_tiles_is_done_on_the_gpu`
- `fn tests::a_texture_copy_into_the_first_rows_of_a_held_buffer_keeps_the_rest`

Changed:

- `code outside any item`
- `struct Resources`
- `fn TextureCache::decoded`
- `fn bind_texture`
- `fn texture_range`
- `fn draw`
- `fn rasterize`
- `mod tests`
- `fn tests::programs_translate_while_drawing_goes_on`

### `zakuro/crates/zakuro-gpu/src/raster/hardware.rs`

Added:

- `struct Slot`
- `const POOL_BLOCK`
- `const POOL_LARGEST`
- `struct Pool`
- `struct PoolBlock`
- `impl Pool`
- `fn Pool::take`
- `fn Pool::give_back`
- `const COMPILER_THREADS`
- `fn Compiler::refine`
- `fn Hardware::rescale`
- `fn Hardware::from_pool`
- `fn Hardware::release`
- `fn Hardware::destroy_copy`
- `fn Hardware::first_level`
- `fn Hardware::level_view`
- `fn Hardware::forget_staged_inputs`
- `fn Hardware::blit_with`
- `fn Hardware::generic_pipeline`
- `fn Hardware::levels_from_memory`
- `fn Hardware::set_bloom`
- `fn Hardware::blooms`
- `fn Hardware::set_anisotropy`
- `fn Hardware::anisotropy`
- `fn Hardware::settle`
- `fn Hardware::texture_copy`
- `fn Hardware::texture_copy_columns`
- `fn Hardware::transfer`
- `fn Hardware::native_transfer`
- `fn Hardware::level_source`
- `fn Hardware::clear_smaller_levels`
- `fn Hardware::copy_level`
- `fn Hardware::native_picture`

Changed:

- `code outside any item`
- `struct Image`
- `struct Copied`
- `fn Filtering::picture`
- `enum Job`
- `enum Made`
- `struct Queue`
- `impl Compiler`
- `fn Compiler::start`
- `fn Compiler::finish`
- `fn compile`
- `fn work`
- `struct Hardware`
- `impl Hardware`
- `fn Hardware::with_device`
- `fn Hardware::image_levels`
- `fn Hardware::destroy_image`
- `fn Hardware::surface_rows`
- `fn Hardware::reads_twin`
- `fn Hardware::blit`
- `fn Hardware::sampler`
- `fn Hardware::pipeline_for`
- `fn Hardware::hand`
- `fn Hardware::take`
- `fn Hardware::draw`
- `fn Hardware::display_transfer`
- `fn Hardware::texture_source`
- `fn Hardware::covers`
- `fn Hardware::holds`
- `fn Hardware::holds_unchanged`
- `fn Hardware::copy_texture`
- `fn Hardware::copies`
- `fn Hardware::picture`
- `fn Hardware::read_picture`
- `fn Hardware::submit`
- `fn Hardware::retire_oldest`
- `fn <Hardware as Drop>::drop`
- `fn render_device`
- `fn tests::a_pixel_standing_in_for_the_shadow_keeps_what_the_bytes_would`

Removed:

- `mod hasher`

Its imports change too.

### `zakuro/crates/zakuro-gpu/src/registers.rs`

Added:

- `const REG_SCISSOR_MODE`
- `const REG_SCISSOR_FROM`
- `const REG_SCISSOR_TO`

Changed:

- `code outside any item`

### `zakuro/crates/zakuro-gpu/src/shader/jit.rs`

Changed:

- `fn compile`

### `zakuro/crates/zakuro-gpu/src/shader/mod.rs`

Added:

- `fn Program::inputs_feeding`
- `fn ShaderUnit::inputs_blending`

Changed:

- `impl Program`
- `impl ShaderUnit`

### `zakuro/crates/zakuro-gpu/src/texture.rs`

Added:

- `const TILE_ORDER`
- `const PARALLEL_TEXELS`
- `fn decode_level`
- `fn decode_levels`
- `fn decoders`
- `fn decode_tile`
- `fn etc1_block`
- `fn etc1_palettes`

Changed:

- `code outside any item`
- `fn decode_etc1_block`

Its imports change too.

### `zakuro/crates/zakuro/src/audio.rs`

Added:

- `struct PlayingSound`
- `impl PlayingSound`
- `fn PlayingSound::next_frame`
- `fn Queue::next_console_sample`
- `fn Audio::play`
- `fn tests::a_frontend_sound_plays_over_the_consoles`

Changed:

- `struct Queue`
- `code outside any item`
- `impl Queue`
- `fn Queue::next`
- `struct Audio`
- `impl Audio`
- `fn Audio::open`
- `fn tests::queue`

### `zakuro/crates/zakuro/src/cli.rs`

Changed:

- `struct Options`
- `const USAGE`
- `fn parse`

Its imports change too.

### `zakuro/crates/zakuro/src/gamepad.rs`

Added:

- `fn Gamepads::lean`

Changed:

- `const DEADZONE`
- `impl Gamepads`

### `zakuro/crates/zakuro/src/gui.rs`

Added:

- `const BOTTOM_SCREEN`
- `fn context`
- `fn tests::the_bottom_screen_is_the_presenters_texture`
- `fn tests::paint`
- `fn tests::paint_with`
- `fn tests::snapshot_the_menus`
- `fn tests::snapshot_the_library`
- `fn tests::snapshot_the_battle_panels`

Changed:

- `fn Gui::new`
- `code outside any item`
- `mod tests`

### `zakuro/crates/zakuro/src/lib.rs`

Added:

- `mod banners`
- `mod console`
- `mod downloads`
- `mod hdtext`
- `mod lz`
- `mod overlays`
- `mod sounds`
- `mod theme`
- `mod update`
- `const CURSOR_HIDES_AFTER`
- `fn App::touch_on_pieces`
- `fn App::marker_spans`
- `fn App::library_source`
- `fn App::change_game`
- `fn App::save_and_rescan`
- `fn App::shown_layout`
- `fn App::bottom_over_layout`
- `fn App::current_scene`
- `fn App::showing_level_up`
- `fn App::bottom_map_screen`
- `fn App::place_bottom_over`
- `fn App::close_bottom_over_with_cancel`
- `fn App::map_overview`
- `fn App::toggle_bottom_over`
- `fn App::uninstall_mod`
- `fn App::install_mod`
- `fn App::poll_update`
- `fn App::window_layout`
- `fn App::bottom_over_frame`
- `fn App::placed_pieces`
- `fn App::bottom_screen_cuts`
- `fn App::banners_on`
- `fn App::read_banners`
- `fn App::button_places`
- `fn mod_setting`

Changed:

- `code outside any item`
- `fn run_with`
- `struct Running`
- `fn Running::new`
- `fn Running::count_frame`
- `struct App`
- `fn <App as ApplicationHandler>::resumed`
- `fn <App as ApplicationHandler>::window_event`
- `impl App`
- `fn App::config`
- `fn App::play`
- `fn App::key`
- `fn App::poll_gamepads`
- `fn App::touch`
- `fn App::apply_settings`
- `fn App::apply_layout`
- `fn App::recompile`
- `fn App::poll_jobs`
- `fn App::act`
- `fn App::step`
- `fn App::emulate`
- `fn App::interface`
- `fn App::present`

Its imports change too.

### `zakuro/crates/zakuro/src/library.rs`

Added:

- `enum Source`
- `fn read_folder`
- `fn read_chosen_files`
- `fn chosen_addon`

Changed:

- `struct Game`
- `code outside any item`
- `struct Library`
- `impl Library`
- `fn Library::scan`
- `fn scan`
- `fn addon`
- `fn read_or_list_unreadable`
- `fn unplayable`
- `fn read_game`
- `struct Smdh`
- `fn Smdh::parse`
- `fn tests::titles_are_read_in_english_first`
- `fn tests::updates_and_dlc_go_with_their_game`

Removed:

- `fn Library::new`
- `fn addons_beside`
- `fn folder_of`
- `fn tests::a_bare_file_name_is_in_the_current_folder`

### `zakuro/crates/zakuro/src/main.rs`

Changed:

- `code outside any item`
- `fn main`

### `zakuro/crates/zakuro/src/menus.rs`

Added:

- `const STATE_SLOTS`
- `struct InstallChoice`
- `enum Confirm`
- `enum SettingsTab`
- `const SETTINGS_TABS`
- `struct ModSwitch`
- `fn Menus::game_card`
- `fn Menus::keybinds_tab`
- `fn Menus::controller_tab`
- `fn Menus::install_choice`
- `fn system_tab`
- `fn cheat_lists`
- `fn graphics_tab`
- `fn mods_tab`
- `fn sound_tab`
- `const ICON`
- `const CARD_WIDTH`
- `fn card_height`
- `const BOTTOM_OVER`
- `enum UpdateButton`
- `fn frame_rate`
- `struct ModSetting`
- `fn tests::the_frame_rate_counts_the_pictures_shown`

Changed:

- `code outside any item`
- `enum Action`
- `struct Menus`
- `impl Menus`
- `fn Menus::library`
- `fn Menus::game`
- `fn Menus::cheats`
- `fn Menus::settings`
- `fn Menus::message`
- `fn progress`
- `mod tests`
- `fn tests::the_settings_fit_a_short_screen`

Its imports change too.

### `zakuro/crates/zakuro/src/recompile.rs`

Added:

- `type ModBuilder`
- `struct ModStep`
- `impl ModStep`
- `fn ModStep::folder_in`
- `fn ModStep::lacks_downloads`
- `fn ModStep::installed`
- `fn ModStep::downloads`
- `fn ModStep::uninstall`
- `fn remove_builds`
- `fn remove_builds_in`
- `fn remove`
- `fn Stage::doing`
- `fn Job::install`
- `fn tests::the_builds_of_one_game_go_and_the_others_stay`
- `fn tests::a_whole_build`

Changed:

- `code outside any item`
- `enum Stage`
- `impl Stage`
- `fn Stage::fraction`
- `struct Job`
- `impl Job`
- `fn Job::start`
- `mod tests`

### `zakuro/crates/zakuro/src/settings.rs`

Added:

- `const Language::IN_THE_GAME`
- `enum BattleUi`
- `impl BattleUi`
- `const BattleUi::ALL`
- `fn BattleUi::name`
- `struct Kept`
- `const ORIGINAL_DISPLAY`
- `impl Kept`
- `fn Kept::of`
- `fn Kept::apply_to`
- `const BOTTOM_OVER_KEY`
- `const BOTTOM_OVER_BUTTON`
- `fn Settings::set_original`
- `fn all_enhancements_on`
- `fn tests::a_new_player_starts_with_every_enhancement_on_and_the_controller_by_its_labels`
- `fn tests::the_bottom_screen_over_the_top_one_keeps_its_binding`

Changed:

- `fn TopShape::name`
- `impl Language`
- `code outside any item`
- `fn <PadButtons as Default>::default`
- `struct Settings`
- `impl Settings`
- `fn <Settings as Default>::default`
- `fn Settings::load`
- `fn tests::missing_fields_take_their_defaults`

Removed:

- `const CameraSource::ALL`
- `const Language::ALL`
- `fn CameraSource::name`
- `impl CameraSource`

### `zakuro/crates/zakuro/src/zig.rs`

Added:

- `fn windowless`
- `fn in_background`

Changed:

- `enum Fetcher`
- `fn Fetcher::find`
- `fn Fetcher::command`
- `fn fetch`
- `code outside any item`
- `fn unpack`

## Changes inside 3dsrecomp

### `3dsrecomp/src/build.rs`

From `patches/3dsrecomp-0003-build-fixes.patch`.

Changed:

- `fn build`

### `3dsrecomp/src/codegen/mod.rs`

From `patches/3dsrecomp-0003-build-fixes.patch`.

Changed:

- `fn tests::compiles`

### `3dsrecomp/src/compile.rs`

From `patches/3dsrecomp-0003-build-fixes.patch`.

Added:

- `type Cancelled`
- `const CREATE_NO_WINDOW`
- `fn windowless`
- `fn run_unless_cancelled`

Changed:

- `fn Compiler::command`
- `fn lower`
- `code outside any item`
- `fn compile`
- `fn objects`
- `fn archive`
- `fn tests::objects_link_however_long_their_paths_are`

### `3dsrecomp/src/main.rs`

From `patches/3dsrecomp-0004-port-build-fix.patch`. The build fixes gave `compile::objects` a test for cancelling, and the `port` command now passes one that never cancels, so the `3dsrecomp` program builds again.

Changed:

- `fn port`

### `3dsrecomp/src/rom.rs`

From `patches/3dsrecomp-0005-dumps-flagged-encrypted.patch`.

Added:

- `fn in_the_clear`
- `fn tests::a_dump_in_the_clear_but_flagged_as_encrypted_is_read`

Changed:

- `fn Title::load`: it reads a dump flagged as encrypted whose contents are in the clear, and says so.

## Changes for Fire Emblem Echoes

From `patches/zakuro-0003-echoes-launcher.patch` and `patches/3dsrecomp-0006-echoes-hints.patch`. They change these items, which the lists above already name:

- `zakuro/crates/zakuro/src/update.rs`: `const RELEASE` starts again at `v0.1.0`, and `const LATEST` asks for the releases of this repository. The test of the release names uses the name of the Echoes launcher.
- `zakuro/crates/zakuro/src/settings.rs`: `const Language::IN_THE_GAME` holds the six languages of the European release of Echoes, with Dutch.
- `zakuro/crates/zakuro/src/menus.rs`: The hints of `fn system_tab` and `fn graphics_tab` name Echoes.
- `zakuro/crates/zakuro-core/src/game_ui.rs`: Added `const FIRE_EMBLEM_ECHOES`, the program id of the European release of Echoes. The game has no description of its screens yet.
- `3dsrecomp/hints.txt`: The section for Fire Emblem Echoes (EUR), where 3dsrecomp starts functions, from a first run of the game.

## Profiling

From `patches/zakuro-0004-profiling.patch`. They change these items, which the lists above already name or which belong to Zakuro:

- `zakuro/crates/zakuro/src/lib.rs`: Added `struct ProfileCounts`, `fn ProfileCounts::of` and `fn Running::log_profile`, and changed `struct Running`, `fn Running::new` and `fn Running::count_frame`. With `--profile`, the launcher writes the frame rate, the console frames, the draws, the instructions, the time of the GPU work and the hottest code to the log every ten seconds, each report for the ten seconds before it.
- `zakuro/crates/zakuro-core/src/lib.rs`: Changed `struct System`, `fn System::new` and `fn System::sample`. A sample of the profiler weighs the instructions that its step ran, so that the profile tells where the instructions go. A step of the interpreter runs one instruction and a step of the recompiled code many, and a sample of each counted the same before.
- `zakuro/crates/zakuro-core/examples/boot.rs`: Changed `fn main`. `ZAKURO_REPORT_EVERY=<frames>` prints the same reports in a run without a window.

## Performance on the GPU

From `patches/zakuro-0005-gpu-performance.patch`. Fire Emblem Echoes uses the same memory as buffers of other widths and kinds from one pass to the next, and its CPU reads parts of what the GPU drew. Each of these had Zakuro wait for the GPU, which kept the 3D scenes and the cutscenes under full speed. They change these items, which the lists above already name or which belong to Zakuro:

- `zakuro/crates/zakuro-gpu/src/raster/hardware.rs`:
  - Added `struct Reshape`, `fn reshapes`, `fn Hardware::reshape_plan` and `fn Hardware::reshape`. When a buffer is used over memory that a buffer of the same kind and tiling drew, the rows move between their images on the GPU, as whole rows of tiles, instead of going to guest memory and back. Memory there must be unchanged since the image last matched it. At scales above 1, the rows keep their resolution. `ZAKURO_GPU_RESHAPE=0` turns this off, along with the next item.
  - Added `struct Recast`, `fn Hardware::recast_plan`, `fn Hardware::recast`, `fn Hardware::recast_pipeline` and `fn Hardware::recast_words`. A D24 or D24S8 depth buffer over memory that an RGBA8 color buffer drew is made from the bytes of the color on the GPU, with `shaders/recast.comp`. The bytes the color did not draw keep what the depth buffer had. The rows of the color buffer past the depth buffer move to a color buffer of their own, so that no two buffers hold the same bytes drawn. A GPU without 24-bit depth formats writes the buffer back as before.
  - Added `struct LateCopy`, `const LATE_FOR`, `fn Hardware::set_late_reads`, `fn Hardware::late_reads`, `fn Hardware::sync_read`, `fn Hardware::read_late`, `fn Hardware::record_late` and `fn Hardware::finished`, and changed `struct Surface`, `fn Hardware::sync_depth`, `fn Hardware::sync_where`, `fn Hardware::rescale` and `impl Drop for Hardware`. With late reads, a read of the CPU of what the GPU drew takes the copy made at the read before, a frame old, instead of waiting for the GPU. The batch then goes to the GPU at once, so that the GPU draws while the CPU goes on. A copy older than 100 ms is not taken. Writes, save states and the draws themselves always wait for what the GPU drew.
  - Added `fn Hardware::holds_now`. After a batch is submitted, a texture of rows that a fill cleared of a buffer still comes from the GPU when memory there is unchanged.
  - Added `fn Hardware::find_or_make`, which `fn Hardware::surface_rows` was doing inline.
  - Added `const UNMORTON`, `fn each_pixel`, `fn encode_color`, `fn encode_depth` and `fn decode_color`, and changed `fn Hardware::upload` and `fn Hardware::store`. The pixels go to and from guest memory on several threads, a band of 8 rows each, and `store` compares memory with the shadow 64 bytes at a time.
- `zakuro/crates/zakuro-gpu/src/raster.rs`: `fn rasterize` asks `holds_now`. Added the tests `a_narrower_buffer_over_drawn_rows_takes_them_on_the_gpu` and `a_depth_buffer_over_a_drawn_color_buffer_is_made_from_its_bytes`.
- `zakuro/crates/zakuro-gpu/src/shader/glsl.rs`: Added `fn compile_compute` and `fn compile_stage`, so that the runtime compiles `recast.comp`. Added the test `the_recast_shader_compiles`.
- `zakuro/crates/zakuro-gpu/src/lib.rs`: Added `fn Gpu::set_late_reads`, `fn Gpu::late_reads` and `fn Gpu::sync_memory_read`. Display transfers and texture copies that the CPU does read their input through `sync_memory_read`.
- `zakuro/crates/zakuro-core/src/lib.rs`: Added `Config::late_reads`.
- `zakuro/crates/zakuro-core/src/loader.rs`: `fn load` turns late reads on when the configuration asks for them.
- `zakuro/crates/zakuro-core/examples/boot.rs`: `ZAKURO_LATE_READS=1` turns late reads on.
- `zakuro/crates/zakuro/src/settings.rs`: Added `Settings::late_reads`, on by default.
- `zakuro/crates/zakuro/src/menus.rs`: The setting Read GPU results a frame late, in `fn graphics_tab`.
- `zakuro/crates/zakuro/src/lib.rs`: `fn App::config` and `fn App::apply_settings` pass the setting on. Original mode turns it off.

## Cutscenes

From `patches/zakuro-0006-cutscene-performance.patch`. The anime cutscenes of Echoes are Mobiclip videos that the game decodes on its CPU, while it draws the same passes as in 3D under them. They ran at about 28 console frames a second, and at about 60 to 64 with these changes, in a test without a window at 3x. They change these items, which the lists above already name:

- `zakuro/crates/zakuro-core/src/lib.rs`: Added `const MOST_PAST_THE_BUDGET`, and changed `fn System::run_recompiled`. A block of recompiled code that does not fit in what is left of the budget runs whole, up to 16384 instructions past the budget, instead of in the interpreter up to the next place the code can be entered. The video decoder of Echoes has a block of 824 instructions, which the interpreter ran about 50 times a frame, 1.2% of the instructions and about a third of the time of a cutscene.
- `zakuro/crates/zakuro-gpu/src/raster/hardware.rs`:
  - Added `enum Plan`, `fn Hardware::plan`, and changed `fn Hardware::surface_rows`. Every surface drawn over the memory of one being looked up comes to it on the GPU, one after the other, when each one can, and they all come down through guest memory otherwise. `fn Hardware::recast_plan` and `fn Hardware::uncast_plan` take the batch, whose surfaces do not count as drawn over the rows they change.
  - Added `struct Uncast`, `fn Hardware::uncast_plan`, `fn Hardware::uncast`, `fn Hardware::uncast_into` and `fn Hardware::uncast_pipeline`. An RGBA8 color buffer over memory that a D24 or D24S8 depth buffer drew is made from the bytes of the depth on the GPU, with `shaders/uncast.comp`. The bytes the depth buffer drew past the color buffer move to a color buffer in plain rows, which holds any run of bytes.
  - Changed `fn Hardware::recast_plan` and `fn Hardware::recast`. A color buffer in plain rows goes into a depth buffer too, whole.
  - Added `fn Hardware::tile_source`, `fn Hardware::holds_tiles` and `fn Hardware::copy_tiles`, and changed `fn Hardware::covers` and `fn Hardware::copy_texture`. An RGBA8 texture without smaller levels that is a run of whole tiles of a buffer the GPU drew, but not rows of it, is copied from the buffer on the GPU. Echoes reads 32 by 64 pixels in the middle of a buffer 128 pixels across, for the blur of its scenes, and the GPU had to write the buffer back first.
- `zakuro/crates/zakuro-gpu/src/raster.rs`: `fn rasterize` asks `holds_tiles` for a texture without smaller levels. Added the tests `a_color_buffer_over_a_drawn_depth_buffer_is_made_from_its_bytes_and_back` and `a_texture_of_tiles_of_a_drawn_buffer_samples_like_memory`.
- `zakuro/crates/zakuro-gpu/src/shader/glsl.rs`: The test `the_recast_shaders_compile` compiles both shaders.

## Data and build files

- `.gitattributes`: The patches keep their line endings on checkout, so that they apply on Windows too.
- `tools/env.sh`: On Windows, Rust links with its own MinGW libraries.

- `zakuro/Cargo.toml`: The ABI crate of 3dsrecomp, taken from the 3dsrecomp folder beside Zakuro.
- `zakuro/crates/zakuro-core/src/enhancements.txt`: The section for Fire Emblem: Awakening (EUR): 16:9, Smooth map sprites and Faster battles, with the Speed setting.
- `zakuro/crates/zakuro-gpu/shaders/raster.frag`: Samples the pictures of texture packs sharply, and blends only across the edge of each pixel. `raster.frag.spv` and `raster_depth.frag.spv` are its compiled forms.
- `zakuro/crates/zakuro/Cargo.toml`: 3dsrecomp, taken from the folder beside Zakuro. serde_json for Update Launcher. cityhasher for the names of the pictures of the HD text.
- `3dsrecomp/hints.txt`: The section for Fire Emblem: Awakening: where 3dsrecomp starts functions.
