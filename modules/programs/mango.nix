{
  flake.nixosModules.mango = {
    inputs,
    pkgs,
    ...
  }: {
    imports = [
      inputs.mango.nixosModules.mango
    ];
    programs.mango.enable = true;
    xdg.portal = {
      enable = true;
      wlr.enable = true;
      config = {
        common = {
          default = ["wlr"];
        };
      };
      extraPortals = [pkgs.xdg-desktop-portal-wlr];
    };
  };
  flake.homeModules.mango = {
    inputs,
    pkgs,
    ...
  }: {
    imports = [
      inputs.mango.hmModules.mango
    ];
    home.packages = with pkgs; [
      wlr-randr
      wdisplays
      wl-mirror
    ];
    wayland.windowManager.mango = {
      enable = true;
      systemd.xdgAutostart = true;
      autostart_sh = ''
        echo
      '';
      settings = {
        exec_once = ''noctalia; dbus-update-activation-environment --systemd DISPLAY WAYLAND_DISPLAY XDG_CURRENT_DESKTOP XDG_SESSION_TYPE NIXOS_OZONE_WL XCURSOR_THEME XCURSOR_SIZE; systemctl --user reset-failed && systemctl --user start mango-session.target'';

        auto_reload_config = 1;

        blur = 0;
        blur_layer = 0;
        blur_optimized = 1;
        blur_params_num_passes = 2;
        blur_params_radius = 5;
        blur_params_noise = 0.02;
        blur_params_brightness = 0.9;
        blur_params_contrast = 0.9;
        blur_params_saturation = 1.2;

        shadows = 0;
        layer_shadows = 0;
        shadow_only_floating = 1;
        shadows_size = 10;
        shadows_blur = 15;
        shadows_position_x = 0;
        shadows_position_y = 0;
        shadows_color = "0x000000ff";

        border_radius = 5;

        no_radius_when_single = 0;
        focused_opacity = 1.0;
        unfocused_opacity = 1.0;

        animations = 0;
        layer_animations = 1;
        animation_type_open = "slide";
        animation_type_close = "slide";
        animation_fade_in = 1;
        animation_fade_out = 1;
        tag_animation_direction = 1;
        zoom_initial_ratio = 0.3;
        zoom_end_ratio = 0.8;
        fade_in_begin_opacity = 0.5;
        fade_out_begin_opacity = 0.8;
        animation_duration_move = 500;
        animation_duration_open = 400;
        animation_duration_tag = 350;
        animation_duration_close = 800;
        animation_duration_focus = 0;
        animation_curve_open = "0.46,1.0,0.29,1";
        animation_curve_move = "0.46,1.0,0.29,1";
        animation_curve_tag = "0.46,1.0,0.29,1";
        animation_curve_close = "0.08,0.92,0,1";
        animation_curve_focus = "0.46,1.0,0.29,1";

        # Scroller Layout Setting
        scroller_structs = 0;
        scroller_default_proportion = 0.7;
        scroller_focus_center = 0;
        scroller_prefer_center = 0;
        edge_scroller_pointer_focus = 1;
        scroller_ignore_proportion_single = 0;
        scroller_default_proportion_single = 1.0;
        scroller_proportion_preset = "0.5,0.7,1.0";

        # Master-Stack Layout Setting
        new_is_master = 1;
        default_master_factor = 0.55;
        default_master_count = 1;
        smart_gaps = 1;

        # Overview Setting
        hotarea_size = 10;
        enable_hotarea = 1;
        overview_gap_inner = 5;
        overview_gap_outer = 30;

        # Misc
        no_border_when_single = 0;
        axis_bind_apply_timeout = 100;
        focus_on_activate = 1;
        sloppy_focus = 1;
        warp_cursor = 1;
        focus_cross_monitor = 0;
        focus_cross_tag = 0;
        enable_floating_snap = 0;
        snap_distance = 30;
        cursor_size = 24;
        drag_tile_to_tile = 1;

        # keyboard
        repeat_rate = 35;
        repeat_delay = 300;
        numlock_on = 0;
        xkb_rules_layout = "us";
        xkb_rules_options = "caps:swapescape";

        # Trackpad
        disable_trackpad = 0;
        tap_to_click = 1;
        tap_and_drag = 1;
        drag_lock = 1;
        trackpad_natural_scrolling = 0;
        # disable_while_typing = 1;
        # left_handed = 0;
        # middle_button_emulation = 0;
        swipe_min_threshold = 1;

        # mouse
        mouse_natural_scrolling = 0;

        gap_inner_horizontal = 5;
        gap_inner_vertical = 5;
        gap_outer_horizontal = 5;
        gap_outer_vertical = 5;

        scratchpad_width_ratio = 0.8;
        scratchpad_height_ratio = 0.9;

        border_px = 2;

        border_color = "0xa89984ff";
        focus_color = "0xa8b665ff";
        urgent_color = "0xe96962ff";

        # layout support:
        tag_rule = [
          "id:1,layout_name:scroller"
          "id:2,layout_name:scroller"
          "id:3,layout_name:scroller"
          "id:4,layout_name:scroller"
          "id:5,layout_name:scroller"
          "id:6,layout_name:scroller"
          "id:7,layout_name:scroller"
          "id:8,layout_name:scroller"
          "id:9,layout_name:scroller"
        ];

        bind = [
          "SUPER+SHIFT,r,reload_config"
          "SUPER,r,spawn,noctalia msg panel-toggle launcher"
          "SUPER+ALT,b,spawn,noctalia msg bar-toggle"
          "SUPER,w,spawn,noctalia msg panel-toggle session"
          "SUPER,t,spawn,noctalia msg panel-toggle control-center"
          "SUPER+SHIFT,w,spawn,noctalia msg session lock"
          "NONE,XF86AudioMute,spawn,noctalia msg volume-mute"
          "NONE,XF86AudioLowerVolume,spawn,noctalia msg volume-down"
          "NONE,XF86AudioRaiseVolume,spawn,noctalia msg volume-up"
          "NONE,XF86MonBrightnessDown,spawn,noctalia msg brightness-down"
          "NONE,XF86MonBrightnessUp,spawn,noctalia msg brightness-up"
          "NONE,XF86AudioPrev,spawn,noctalia msg media previous"
          "NONE,XF86AudioPlay,spawn,noctalia msg media toggle"
          "NONE,XF86AudioNext,spawn,noctalia msg media next"
          "NONE,XF86TouchpadToggle,spawn,noctalia msg brightness-set 1"
          "NONE,F1,spawn,noctalia msg volume-mute"
          "NONE,F2,spawn,noctalia msg volume-down"
          "NONE,F3,spawn,noctalia msg volume-up"
          "NONE,F4,spawn,noctalia msg brightness-down"
          "NONE,F5,spawn,noctalia msg brightness-up"
          "NONE,F6,spawn,noctalia msg brightness-set 1"
          "SUPER,s,spawn,noctalia msg screenshot-region"
          "SUPER,b,spawn,zen-beta"
          "SUPER,Return,spawn,foot"
          "SUPER+SHIFT,b,spawn,brave-origin --incognito"
          "SUPER,m,spawn,proton-mail"
          "SUPER,p,spawn,proton-pass"
          "SUPER,v,spawn,toggle-vpn"
          "SUPER+SHIFT,v,spawn,protonvpn-app"
          "SUPER,a,spawn,proton-authenticator"
          "SUPER,e,spawn,foot yazi"
          "SUPER+SHIFT,e,spawn,thunar"
          "SUPER+SHIFT,q,quit"
          "SUPER,q,killclient,"
          "SUPER,Tab,focusstack,next"
          "SUPER,h,focusdir,left"
          "SUPER,l,focusdir,right"
          "SUPER,k,focusdir,up"
          "SUPER,j,focusdir,down"
          "SUPER+SHIFT,Up,exchange_client,up"
          "SUPER+SHIFT,Down,exchange_client,down"
          "SUPER+SHIFT,Left,exchange_client,left"
          "SUPER+SHIFT,Right,exchange_client,right"
          "SUPER,g,toggleglobal,"
          "ALT,Tab,toggleoverview,"
          "SUPER+SHIFT,f,togglefloating,"
          "ALT,a,togglemaximizescreen,"
          "SUPER,f,togglefullscreen,"
          "ALT+SHIFT,f,togglefakefullscreen,"
          "SUPER,i,minimized,"
          "SUPER+SHIFT,o,toggleoverlay,"
          "SUPER+SHIFT,I,restore_minimized"
          "ALT,z,toggle_scratchpad"
          "ALT,e,set_proportion,1.0"
          "ALT,x,switch_proportion_preset,"
          "SUPER+ALT,s,switch_layout"
          "SUPER,1,view,1,0"
          "SUPER,2,view,2,0"
          "SUPER,3,view,3,0"
          "SUPER,4,view,4,0"
          "SUPER,5,view,5,0"
          "SUPER,6,view,6,0"
          "SUPER,7,view,7,0"
          "SUPER,8,view,8,0"
          "SUPER,9,view,9,0"
          "SUPER+SHIFT,1,tag,1,0"
          "SUPER+SHIFT,2,tag,2,0"
          "SUPER+SHIFT,3,tag,3,0"
          "SUPER+SHIFT,4,tag,4,0"
          "SUPER+SHIFT,5,tag,5,0"
          "SUPER+SHIFT,6,tag,6,0"
          "SUPER+SHIFT,7,tag,7,0"
          "SUPER+SHIFT,8,tag,8,0"
          "SUPER+SHIFT,9,tag,9,0"
          "SUPER+shift,h,focusmon,left"
          "SUPER+shift,j,focusmon,down"
          "SUPER+shift,k,focusmon,up"
          "SUPER+shift,l,focusmon,right"
          "SUPER+Alt,h,tagmon,left"
          "SUPER+Alt,j,tagmon,down"
          "SUPER+Alt,k,tagmon,up"
          "SUPER+Alt,l,tagmon,right"
          "ALT+SHIFT,X,incgaps,1"
          "ALT+SHIFT,Z,incgaps,-1"
          "ALT+SHIFT,R,togglegaps"
          "CTRL+SHIFT,Up,movewin,+0,-50"
          "CTRL+SHIFT,Down,movewin,+0,+50"
          "CTRL+SHIFT,Left,movewin,-50,+0"
          "CTRL+SHIFT,Right,movewin,+50,+0"
          "SUPER,Up,resizewin,+0,-50"
          "SUPER,Down,resizewin,+0,+50"
          "SUPER,Left,resizewin,-50,+0"
          "SUPER,Right,resizewin,+50,+0"
        ];

        mousebind = [
          "SUPER,btn_left,moveresize,curmove"
          "SUPER,btn_right,moveresize,curresize"
        ];

        axisbind = [
          "SUPER,UP,viewtoleft_have_client"
          "SUPER,DOWN,viewtoright_have_client"
        ];

        # monitor_rule = [
        #   "name:HDMI-A-1,width:3440,height:1440,refresh:60,x:0,y:1080,scale:1"
        #   "name:eDP-1,width:1920,height:1080,refresh:60,x:760,y:0,scale:1"
        #   "name:DP-1,width:3440,height:1440,refresh:180,x:0,y:0,scale:1"
        # ];
        source = [
          "/home/koenstevens/.config/mango/monitors.conf"
        ];
        allow_tearing = 1;
      };
    };
  };
}
