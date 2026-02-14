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

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}

// Alternativa directa para inyectar configuración en subproyectos
subprojects {
    tasks.whenTaskAdded {
        // Esta aproximación espera a que las tareas se añadan para forzar la configuración
    }
    
    // Fuerza la configuración del namespace en módulos que tengan android
    project.pluginManager.withPlugin("com.android.library") {
        configureAndroidNamespace(project)
    }
    project.pluginManager.withPlugin("com.android.application") {
        configureAndroidNamespace(project)
    }
}

fun configureAndroidNamespace(project: Project) {
    val android = project.extensions.getByName("android") as? com.android.build.gradle.BaseExtension
    if (android != null && android.namespace == null) {
        android.namespace = project.group.toString()
    }
}