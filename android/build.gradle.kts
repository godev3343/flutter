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
// posthog_flutter пиннит compileSdkVersion 33, но его транзитивные AndroidX-зависимости
// (fragment 1.7.1, window 1.2.0) требуют compileSdk 34+. Поднимаем compileSdk у всех
// android-подпроектов до 36. Регистрируем afterEvaluate ДО evaluationDependsOn ниже,
// иначе проект уже будет вычислен (Cannot run afterEvaluate ...).
subprojects {
    afterEvaluate {
        val androidExt = extensions.findByName("android")
        if (androidExt is com.android.build.gradle.BaseExtension) {
            androidExt.compileSdkVersion(36)
        }
    }
}
subprojects {
    project.evaluationDependsOn(":app")
}

// posthog_flutter (и др. старые плагины) пиннят Kotlin languageVersion/apiVersion = 1.6,
// который компилятор Kotlin 2.3+ (его тянет AGP 9 в Flutter 3.44) больше не поддерживает
// (e: Language version 1.6 is no longer supported). Принудительно поднимаем до 2.0.
subprojects {
    tasks.withType(org.jetbrains.kotlin.gradle.tasks.KotlinCompile::class.java)
        .configureEach {
            compilerOptions {
                languageVersion.set(org.jetbrains.kotlin.gradle.dsl.KotlinVersion.KOTLIN_2_0)
                apiVersion.set(org.jetbrains.kotlin.gradle.dsl.KotlinVersion.KOTLIN_2_0)
            }
        }
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
