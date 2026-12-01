import com.android.build.gradle.AppExtension

val android = project.extensions.getByType(AppExtension::class.java)

android.apply {
    flavorDimensions("flavor-type")

    productFlavors {
        create("dev") {
            dimension = "flavor-type"
            applicationId = "com.example.solarcheck.dev"
            resValue(type = "string", name = "app_name", value = "Solar check DEV")
        }
        create("prod") {
            dimension = "flavor-type"
            applicationId = "com.example.solarcheck"
            resValue(type = "string", name = "app_name", value = "Solar Check")
        }
    }

    buildFeatures.resValues = true
}