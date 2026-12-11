# FAQ

**Does this install a Hadoop cluster?** No. It installs Spark in local mode for learning on one computer.

**Do I need Docker?** No, not for the native Windows setup.

**Why Python 3.12?** It is the pinned Python baseline for this reproducible student environment.

**Why Java 17?** It is the JDK baseline selected for this Spark setup.

**Is winutils included?** No. Apache does not publish official Windows winutils binaries, and this repository avoids bundling unverified executables.

**Does cleanup uninstall Python or Java?** No. It removes only this repository's virtual environment and generated output folders.
