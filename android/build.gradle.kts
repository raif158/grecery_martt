// Top-level build file where you can add configuration options common to all sub-projects/modules.

plugins {
    // Existing plugins (if any) go here
    // For example:
    // id("com.android.application") version "8.2.0" apply false
    // id("org.jetbrains.kotlin.android") version "1.9.0" apply false

    // Add the dependency for the Google services Gradle plugin
    id("com.google.gms.google-services") version "4.4.3" apply false}

allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

val newBuildDir: Directory = rootProject.layout.buildDirectory.dir("../../build").get()
rootProject.layout.buildDirectory.value(newBuildDir)

subprojects {
    val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)
    project.layout.buildDirectory.value(newSubprojectBuildDir)
}

// This line ensures that subprojects are evaluated after the 'app' module.
// It's often used when subprojects have dependencies on the 'app' module's configuration.
subprojects {
    project.evaluationDependsOn(":app")
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
