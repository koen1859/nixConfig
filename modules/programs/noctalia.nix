{
  flake.homeModules.noctalia = {pkgs, ...}: {
    programs.noctalia = {
      enable = true;
      package = pkgs.noctalia;
      settings = fromTOML ''
        settingsVersion = 59

        [appLauncher]
        autoPasteClipboard = false
        clipboardWatchImageCommand = "wl-paste --type image --watch cliphist store"
        clipboardWatchTextCommand = "wl-paste --type text --watch cliphist store"
        clipboardWrapText = true
        customLaunchPrefix = ""
        customLaunchPrefixEnabled = false
        density = "default"
        enableClipPreview = true
        enableClipboardChips = true
        enableClipboardHistory = false
        enableClipboardSmartIcons = true
        enableSessionSearch = true
        enableSettingsSearch = true
        enableWindowsSearch = true
        iconMode = "tabler"
        ignoreMouseInput = false
        overviewLayer = false
        pinnedApps = []
        position = "center"
        screenshotAnnotationTool = ""
        showCategories = true
        showIconBackground = false
        sortByMostUsed = true
        terminalCommand = "foot"
        viewMode = "list"

        [audio]
        mprisBlacklist = []
        preferredPlayer = ""
        spectrumFrameRate = 165
        spectrumMirrored = true
        visualizerType = "linear"
        volumeFeedback = false
        volumeFeedbackSoundFile = ""
        volumeOverdrive = false
        volumeStep = 5

        [bar]
        autoHideDelay = 500
        autoShowDelay = 150
        backgroundOpacity = 1.0
        barType = "simple"
        capsuleColorKey = "none"
        capsuleOpacity = 1
        contentPadding = 2
        density = "default"
        displayMode = "always_visible"
        enableExclusionZoneInset = true
        fontScale = 1
        frameRadius = 12
        frameThickness = 8
        hideOnOverview = false
        marginHorizontal = 4
        marginVertical = 4
        middleClickAction = "none"
        middleClickCommand = ""
        middleClickFollowMouse = false
        monitors = []
        mouseWheelAction = "none"
        mouseWheelWrap = true
        outerCorners = false
        position = "top"
        reverseScroll = false
        rightClickAction = "controlCenter"
        rightClickCommand = ""
        rightClickFollowMouse = true
        screenOverrides = []
        showCapsule = false
        showOnWorkspaceSwitch = true
        showOutline = false
        useSeparateOpacity = true
        widgetSpacing = 6

            [bar.widgets]
            center = [ "workspaces" ]
            end = [
                "media",
                "tray",
                "bar",
                "notifications",
                "clipboard",
                "network",
                "bluetooth",
                "volume",
                "brightness",
                "battery",
                "control-center",
                "session",
                "clock"
            ]
            margin_edge = 0
            margin_ends = 0
            radius = 0
            shadow = false
            start = [ "launcher", "wallpaper", "sysmon", "cpu", "ram", "temp" ]

                [[bar.widgets.left]]
                colorizeDistroLogo = false
                colorizeSystemIcon = "none"
                customIconPath = ""
                enableColorization = false
                icon = "noctalia"
                id = "ControlCenter"
                useDistroLogo = true

                [[bar.widgets.left]]
                compactMode = true
                diskPath = "/"
                iconColor = "none"
                id = "SystemMonitor"
                showCpuCores = true
                showCpuFreq = true
                showCpuTemp = true
                showCpuUsage = true
                showDiskAvailable = false
                showDiskUsage = false
                showDiskUsageAsPercent = false
                showGpuTemp = false
                showLoadAverage = false
                showMemoryAsPercent = false
                showMemoryUsage = true
                showNetworkStats = false
                showSwapUsage = false
                textColor = "none"
                useMonospaceFont = true
                usePadding = false

                [[bar.widgets.left]]
                colorizeIcons = false
                hideMode = "hidden"
                id = "ActiveWindow"
                maxWidth = 145
                scrollingMode = "hover"
                showIcon = true
                textColor = "none"
                useFixedWidth = false

                [[bar.widgets.left]]
                compactMode = false
                hideMode = "hidden"
                hideWhenIdle = false
                id = "MediaMini"
                maxWidth = 145
                panelShowAlbumArt = true
                scrollingMode = "hover"
                showAlbumArt = true
                showArtistFirst = true
                showProgressRing = true
                showVisualizer = false
                textColor = "none"
                useFixedWidth = false
                visualizerType = "linear"

                [[bar.widgets.right]]
                id = "plugin:mangowc-layout-switcher"

                [[bar.widgets.right]]
                hideWhenZero = false
                hideWhenZeroUnread = false
                iconColor = "none"
                id = "NotificationHistory"
                showUnreadBadge = true
                unreadBadgeColor = "primary"

                [[bar.widgets.right]]
                deviceNativePath = "__default__"
                displayMode = "graphic-clean"
                hideIfIdle = false
                hideIfNotDetected = true
                id = "Battery"
                showNoctaliaPerformance = true
                showPowerProfiles = true

                [[bar.widgets.right]]
                displayMode = "onhover"
                iconColor = "none"
                id = "Volume"
                middleClickCommand = "pwvucontrol || pavucontrol"
                textColor = "none"

                [[bar.widgets.right]]
                applyToAllMonitors = false
                displayMode = "onhover"
                iconColor = "none"
                id = "Brightness"
                textColor = "none"

                [[bar.widgets.right]]
                displayMode = "onhover"
                iconColor = "none"
                id = "Bluetooth"
                textColor = "none"

                [[bar.widgets.right]]
                displayMode = "onhover"
                iconColor = "none"
                id = "Network"
                textColor = "none"

                [[bar.widgets.right]]
                clockColor = "none"
                customFont = ""
                formatHorizontal = "HH:mm dddm MMM dd"
                formatVertical = "HH mm - dd MM"
                id = "Clock"
                tooltipFormat = "HH:mm ddd, MMM dd"
                useCustomFont = false

        [brightness]
        backlightDeviceMappings = []
        brightnessStep = 5
        enableDdcSupport = true
        enforceMinimum = true

        [[calendar.cards]]
        enabled = true
        id = "calendar-header-card"

        [[calendar.cards]]
        enabled = true
        id = "calendar-month-card"

        [[calendar.cards]]
        enabled = true
        id = "weather-card"

        [colorSchemes]
        darkMode = true
        generationMethod = "tonal-spot"
        manualSunrise = "06:30"
        manualSunset = "18:30"
        monitorForColors = ""
        predefinedScheme = "Gruvbox"
        schedulingMode = "off"
        useWallpaperColors = false

        [controlCenter]
        diskPath = "/"
        position = "top_center"

            [[controlCenter.shortcuts.left]]
            id = "Network"

            [[controlCenter.shortcuts.left]]
            id = "Bluetooth"

            [[controlCenter.shortcuts.left]]
            id = "WallpaperSelector"

            [[controlCenter.shortcuts.left]]
            id = "NoctaliaPerformance"

            [[controlCenter.shortcuts.right]]
            id = "Notifications"

            [[controlCenter.shortcuts.right]]
            id = "PowerProfile"

            [[controlCenter.shortcuts.right]]
            id = "KeepAwake"

            [[controlCenter.shortcuts.right]]
            id = "NightLight"

            [[controlCenter.cards]]
            enabled = true
            id = "profile-card"

            [[controlCenter.cards]]
            enabled = true
            id = "shortcuts-card"

            [[controlCenter.cards]]
            enabled = true
            id = "audio-card"

            [[controlCenter.cards]]
            enabled = false
            id = "brightness-card"

            [[controlCenter.cards]]
            enabled = true
            id = "weather-card"

            [[controlCenter.cards]]
            enabled = true
            id = "media-sysmon-card"

        [control_center]
        sidebar = "full"
        sidebar_section = "full"

        [desktopWidgets]
        enabled = false
        gridSnap = false
        gridSnapScale = false
        monitorWidgets = []
        overviewEnabled = true

        [dock]
        animationSpeed = 1
        backgroundOpacity = 1
        background_opacity = 1.0
        colorizeIcons = false
        deadOpacity = 0.59999999999999998
        displayMode = "auto_hide"
        dockType = "floating"
        enabled = false
        floatingRatio = 1
        groupApps = false
        groupClickAction = "cycle"
        groupContextMenuMode = "extended"
        groupIndicatorStyle = "dots"
        inactiveIndicators = false
        indicatorColor = "primary"
        indicatorOpacity = 0.59999999999999998
        indicatorThickness = 3
        launcherIcon = ""
        launcherIconColor = "none"
        launcherPosition = "end"
        launcherUseDistroLogo = false
        onlySameOutput = true
        pinnedApps = []
        pinnedStatic = false
        position = "bottom"
        showDockIndicator = false
        showLauncherIcon = false
        sitOnFrame = false
        size = 1

        [general]
        allowPanelsOnScreenWithoutBar = true
        allowPasswordWithFprintd = false
        animationDisabled = true
        animationSpeed = 1
        autoStartAuth = false
        avatarImage = "/home/koenstevens/.face"
        boxRadiusRatio = 1
        clockFormat = "hh\\nmm"
        clockStyle = "custom"
        compactLockScreen = false
        dimmerOpacity = 0.20000000000000001
        enableBlurBehind = false
        enableLockScreenCountdown = true
        enableLockScreenMediaControls = false
        enableShadows = false
        forceBlackScreenCorners = false
        iRadiusRatio = 1
        language = ""
        lockOnSuspend = true
        lockScreenAnimations = false
        lockScreenBlur = 0
        lockScreenCountdownDuration = 10000
        lockScreenMonitors = []
        lockScreenTint = 0
        passwordChars = true
        radiusRatio = 1
        reverseScroll = false
        scaleRatio = 1
        screenRadiusRatio = 1
        shadowDirection = "bottom_right"
        shadowOffsetX = 2
        shadowOffsetY = 3
        showChangelogOnStartup = true
        showHibernateOnLockScreen = false
        showScreenCorners = false
        showSessionButtonsOnLockScreen = true
        telemetryEnabled = false

            [general.keybinds]
            keyDown = [ "Down" ]
            keyEnter = [ "Return", "Enter" ]
            keyEscape = [ "Esc" ]
            keyLeft = [ "Left" ]
            keyRemove = [ "Del" ]
            keyRight = [ "Right" ]
            keyUp = [ "Up" ]

        [hooks]
        colorGeneration = ""
        darkModeChange = ""
        enabled = false
        performanceModeDisabled = ""
        performanceModeEnabled = ""
        screenLock = ""
        screenUnlock = ""
        session = ""
        startup = ""
        wallpaperChange = ""

        [idle]
        customCommands = "[]"
        enabled = false
        fadeDuration = 5
        lockCommand = ""
        lockTimeout = 660
        resumeLockCommand = ""
        resumeScreenOffCommand = ""
        resumeSuspendCommand = ""
        screenOffCommand = ""
        screenOffTimeout = 600
        suspendCommand = ""
        suspendTimeout = 1800

        [location]
        analogClockInCalendar = false
        auto_locate = true
        firstDayOfWeek = -1
        hideWeatherCityName = false
        hideWeatherTimezone = false
        name = "Groningen"
        showCalendarEvents = true
        showCalendarWeather = true
        showWeekNumberInCalendar = false
        use12hourFormat = false
        useFahrenheit = false
        weatherEnabled = true
        weatherShowEffects = true

        [lockscreen_widgets]
        enabled = false
        schema_version = 1
        widget_order = [ "lockscreen-login-box@HDMI-A-1", "lockscreen-login-box@eDP-1" ]

            [lockscreen_widgets.grid]
            cell_size = 16
            major_interval = 4
            visible = true

            [lockscreen_widgets.widget."lockscreen-login-box@HDMI-A-1"]
            box_height = 196.0
            box_width = 720.0
            cx = 1720.0
            cy = 1360.666748046875
            output = "HDMI-A-1"
            placement_height = 1440.0
            placement_width = 3440.0
            rotation = 0.0
            type = "login_box"

                [lockscreen_widgets.widget."lockscreen-login-box@HDMI-A-1".settings]
                background_color = "surface_container"
                background_opacity = 0.88
                background_radius = 12.0
                center_password_text = false
                input_opacity = 1.0
                input_radius = 6.0
                layout = "regular"
                show_caps_lock = true
                show_keyboard_layout = true
                show_login_button = true
                show_media = true
                show_session_buttons = true
                show_unlock_hint = true
                show_weather = true

            [lockscreen_widgets.widget."lockscreen-login-box@eDP-1"]
            box_height = 196.0
            box_width = 720.0
            cx = 960.0
            cy = 957.00006103515625
            output = "eDP-1"
            placement_height = 1080.0
            placement_width = 1920.0
            rotation = 0.0
            type = "login_box"

                [lockscreen_widgets.widget."lockscreen-login-box@eDP-1".settings]
                center_password_text = false
                layout = "regular"
                show_caps_lock = true
                show_keyboard_layout = true
                show_login_button = true
                show_media = true
                show_session_buttons = true
                show_unlock_hint = true
                show_weather = true

        [network]
        airplaneModeEnabled = false
        bluetoothAutoConnect = true
        bluetoothDetailsViewMode = "grid"
        bluetoothHideUnnamedDevices = false
        bluetoothRssiPollIntervalMs = 60000
        bluetoothRssiPollingEnabled = false
        disableDiscoverability = false
        networkPanelView = "wifi"
        wifiDetailsViewMode = "grid"
        wifiEnabled = true

        [nightLight]
        autoSchedule = true
        dayTemp = "6500"
        enabled = true
        forced = false
        manualSunrise = "06:30"
        manualSunset = "18:30"
        nightTemp = "4000"

        [nightlight]
        enabled = true

        [noctaliaPerformance]
        disableDesktopWidgets = true
        disableWallpaper = true

        [notification]
        background_opacity = 1.0

        [notifications]
        backgroundOpacity = 1
        clearDismissed = true
        criticalUrgencyDuration = 15
        density = "default"
        enableBatteryToast = true
        enableKeyboardLayoutToast = true
        enableMarkdown = false
        enableMediaToast = true
        enabled = true
        location = "top_right"
        lowUrgencyDuration = 3
        monitors = []
        normalUrgencyDuration = 8
        overlayLayer = true
        respectExpireTimeout = false

            [notifications.saveToHistory]
            critical = true
            low = true
            normal = true

            [notifications.sounds]
            criticalSoundFile = ""
            enabled = false
            excludedApps = "discord,firefox,chrome,chromium,edge"
            lowSoundFile = ""
            normalSoundFile = ""
            separateSounds = false
            volume = 0.5

        [osd]
        autoHideMs = 2000
        backgroundOpacity = 1
        background_opacity = 1.0
        enabled = true
        enabledTypes = [ 0, 1, 2, 3 ]
        location = "top_right"
        monitors = []
        overlayLayer = true

        [plugins]
        autoUpdate = false
        enabled = [ "prponkshe/mango-displays", "ezequiel/mango_layouts", "mindnbytes/nix-status" ]
        notifyUpdates = true

        [sessionMenu]
        countdownDuration = 10000
        enableCountdown = false
        largeButtonsLayout = "single-row"
        largeButtonsStyle = true
        position = "center"
        showHeader = true
        showKeybinds = true

            [[sessionMenu.powerOptions]]
            action = "lock"
            command = ""
            countdownEnabled = true
            enabled = true
            keybind = "1"

            [[sessionMenu.powerOptions]]
            action = "suspend"
            command = ""
            countdownEnabled = true
            enabled = true
            keybind = "2"

            [[sessionMenu.powerOptions]]
            action = "hibernate"
            command = ""
            countdownEnabled = true
            enabled = true
            keybind = "3"

            [[sessionMenu.powerOptions]]
            action = "reboot"
            command = ""
            countdownEnabled = true
            enabled = true
            keybind = "4"

            [[sessionMenu.powerOptions]]
            action = "logout"
            command = ""
            countdownEnabled = true
            enabled = true
            keybind = "5"

            [[sessionMenu.powerOptions]]
            action = "shutdown"
            command = ""
            countdownEnabled = true
            enabled = true
            keybind = "6"

            [[sessionMenu.powerOptions]]
            action = "rebootToUefi"
            command = ""
            countdownEnabled = true
            enabled = true
            keybind = "7"

            [[sessionMenu.powerOptions]]
            action = "userspaceReboot"
            command = ""
            countdownEnabled = true
            enabled = true
            keybind = "8"

        [shell]
        external_ip_enabled = true
        font_family = "JetBrainsMono NF"
        telemetry_enabled = false

            [shell.animation]
            enabled = false

            [shell.launcher.providers.emoji]
            global = true

            [shell.launcher.providers.session]
            global = true

            [shell.launcher.providers.wallpaper]
            global = true

            [shell.launcher.providers.windows]
            global = true

            [shell.panel]
            control_center_placement = "floating"
            control_center_position = "center"
            session_placement = "floating"
            session_position = "center"
            shadow = false
            wallpaper_placement = "floating"
            wallpaper_position = "center"

        [systemMonitor]
        batteryCriticalThreshold = 5
        batteryWarningThreshold = 20
        cpuCriticalThreshold = 90
        cpuWarningThreshold = 80
        criticalColor = ""
        diskAvailCriticalThreshold = 10
        diskAvailWarningThreshold = 20
        diskCriticalThreshold = 90
        diskWarningThreshold = 80
        enableDgpuMonitoring = true
        externalMonitor = "resources || missioncenter || jdsystemmonitor || corestats || system-monitoring-center || gnome-system-monitor || plasma-systemmonitor || mate-system-monitor || ukui-system-monitor || deepin-system-monitor || pantheon-system-monitor"
        gpuCriticalThreshold = 90
        gpuWarningThreshold = 80
        memCriticalThreshold = 90
        memWarningThreshold = 80
        swapCriticalThreshold = 90
        swapWarningThreshold = 80
        tempCriticalThreshold = 90
        tempWarningThreshold = 80
        useCustomColors = false
        warningColor = ""

        [templates]
        activeTemplates = []
        enableUserTheming = false

        [theme]
        builtin = "Gruvbox"
        community_palette = "Solarized"
        custom_palette = "stylix"
        mode = "dark"
        source = "builtin"

        [ui]
        boxBorderEnabled = false
        fontDefault = "Montserrat"
        fontDefaultScale = 1
        fontFixed = "monospace"
        fontFixedScale = 1
        panelBackgroundOpacity = 0.93000000000000005
        panelsAttachedToBar = true
        scrollbarAlwaysVisible = false
        settingsPanelMode = "attached"
        settingsPanelSideBarCardStyle = true
        tooltipsEnabled = true
        translucentWidgets = false

        [wallpaper]
        automationEnabled = false
        directory = "/home/koenstevens/.dotfiles/wallpapers"
        enableMultiMonitorDirectories = false
        enabled = true
        favorites = []
        fillColor = "#000000"
        fillMode = "crop"
        hideWallpaperFilenames = false
        overviewBlur = 0.40000000000000002
        overviewEnabled = false
        overviewTint = 0.59999999999999998
        panelPosition = "follow_bar"
        randomIntervalSec = 300
        setWallpaperOnAllMonitors = true
        showHiddenFiles = false
        skipStartupTransition = false
        solidColor = "#1a1a2e"
        sortOrder = "name"
        transitionDuration = 1500
        transitionEdgeSmoothness = 0.050000000000000003
        transitionType = [ "fade", "disc", "stripes", "wipe", "pixelate", "honeycomb" ]
        useSolidColor = false
        useWallhaven = false
        viewMode = "single"
        wallhavenApiKey = ""
        wallhavenCategories = "111"
        wallhavenOrder = "desc"
        wallhavenPurity = "100"
        wallhavenQuery = ""
        wallhavenRatios = ""
        wallhavenResolutionHeight = ""
        wallhavenResolutionMode = "atleast"
        wallhavenResolutionWidth = ""
        wallhavenSorting = "relevance"
        wallpaperChangeMode = "random"

            [wallpaper.default]
            path = "/home/koenstevens/.dotfiles/wallpapers/gruvbox-mountain-village.png"

            [wallpaper.last]
            path = "/home/koenstevens/.dotfiles/wallpapers/gruvbox-mountain-village.png"

            [wallpaper.monitors.eDP-1]
            path = "/home/koenstevens/.dotfiles/wallpapers/gruvbox-mountain-village.png"

            [[wallpaper.monitorDirectories]]
            directory = "/home/koenstevens/.dotfiles/wallpapers"
            name = "DP-1"
            wallpaper = ""

            [[wallpaper.monitorDirectories]]
            directory = "/home/koenstevens/.dotfiles/wallpapers"
            name = "DP-2"
            wallpaper = ""

        [weather]
        auto_locate = true

        [widget.bar]
        type = "prponkshe/mango-displays:bar"
      '';
    };
  };
}
