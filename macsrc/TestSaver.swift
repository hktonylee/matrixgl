import ScreenSaver

let url = URL(fileURLWithPath: CommandLine.arguments[1]).resolvingSymlinksInPath()
guard let bundle = Bundle(url: url) else { fatalError("Missing screen saver bundle") }
try bundle.loadAndReturnError()
precondition(bundle.principalClass is ScreenSaverView.Type, "Invalid screen saver principal class")
