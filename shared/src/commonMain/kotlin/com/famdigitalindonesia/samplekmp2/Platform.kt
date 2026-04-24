package com.famdigitalindonesia.samplekmp2

interface Platform {
    val name: String
}

expect fun getPlatform(): Platform