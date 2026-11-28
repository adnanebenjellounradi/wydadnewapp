import org.gradle.api.file.Directory
import org.gradle.api.tasks.Delete
import org.gradle.api.tasks.compile.JavaCompile
import org.jetbrains.kotlin.gradle.dsl.JvmTarget
import org.jetbrains.kotlin.gradle.tasks.KotlinCompile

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
// Aligne compileSdk des plugins (ex. share_plus compilé en 33) sur celui de l'app
fun Project.alignCompileSdk() {
    if (name == "app") return
    val ext = extensions.findByName("android") ?: return
    val appExt = rootProject.findProject(":app")?.extensions?.findByName("android")
    val appSdk = appExt?.javaClass?.methods
        ?.firstOrNull { it.name == "getCompileSdk" && it.parameterCount == 0 }
        ?.invoke(appExt) as? Int ?: 36
    val getter = ext.javaClass.methods.firstOrNull { it.name == "getCompileSdk" && it.parameterCount == 0 }
    val current = getter?.invoke(ext) as? Int
    if (current == null || current < appSdk) {
        ext.javaClass.methods
            .firstOrNull { it.name == "setCompileSdk" && it.parameterCount == 1 }
            ?.invoke(ext, appSdk)
    }
}
subprojects {
    if (state.executed) alignCompileSdk() else afterEvaluate { alignCompileSdk() }
}
subprojects {
    project.evaluationDependsOn(":app")
}

// JVM 17 pour Java et Kotlin dans tous les modules (plugins compris)
gradle.projectsEvaluated {
    allprojects {
        tasks.withType<JavaCompile>().configureEach {
            sourceCompatibility = JavaVersion.VERSION_17.toString()
            targetCompatibility = JavaVersion.VERSION_17.toString()
        }
        tasks.withType<KotlinCompile>().configureEach {
            compilerOptions {
                jvmTarget.set(JvmTarget.JVM_17)
            }
        }
    }
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
