package io.github.alialmatrafi.orbstateanimations

import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.ui.Modifier
import com.airbnb.lottie.compose.LottieAnimation
import com.airbnb.lottie.compose.LottieCompositionSpec
import com.airbnb.lottie.compose.LottieConstants
import com.airbnb.lottie.compose.rememberLottieComposition

@Composable
fun OrbAnimation(
    orbType: OrbType,
    state: OrbState,
    modifier: Modifier = Modifier
) {
    val assetPath = OrbAnimationAsset.relativePath(type = orbType, state = state, extension = "json")
    val composition by rememberLottieComposition(LottieCompositionSpec.Asset(assetPath))

    LottieAnimation(
        composition = composition,
        iterations = if (state.isLoopState) LottieConstants.IterateForever else 1,
        modifier = modifier
    )
}
