allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

val newBuildDir: Directory =
    rootProject.layout.buildDirectory
        .dir("../../build")
        .get()
rootProject.layout.buildDirectory.value(newBuildDir)

subprojects {
    val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)
    project.layout.buildDirectory.value(newSubprojectBuildDir)
}
subprojects {
    project.evaluationDependsOn(":app")
}

// Force plugins (e.g. permission_handler) onto an installed platform SDK.
subprojects {
    afterEvaluate {
        val androidExt = project.extensions.findByName("android") ?: return@afterEvaluate
        try {
            val method = androidExt.javaClass.methods.firstOrNull {
                it.name == "setCompileSdkVersion" || it.name == "setCompileSdk"
            }
            method?.invoke(androidExt, 36)
            // AGP DSL: compileSdk property
            val field = androidExt.javaClass.methods.firstOrNull { it.name == "compileSdk" && it.parameterCount == 1 }
            field?.invoke(androidExt, 36)
        } catch (_: Exception) {
            // ignore plugins without android extension mutability
        }
        try {
            val compileSdk = androidExt.javaClass.getMethod("getCompileSdk")
            // Kotlin DSL style via extension
            (androidExt as? com.android.build.gradle.BaseExtension)?.compileSdkVersion(36)
        } catch (_: Exception) {
        }
    }
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
