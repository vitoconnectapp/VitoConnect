package app.vitoconnect.receiver

import app.vitoconnect.android.CallMedia
import app.vitoconnect.android.NativeCallOpus
import org.junit.Assert.assertFalse
import org.junit.Assert.assertTrue
import org.junit.Test

class DownlinkCodecTest {
    @Test fun libOpusRequiresAnExplicitSingleFrameL2capOffer() {
        assertTrue(NativeCallOpus.acceptsDownlink(CallMedia.COC, offered = true, paired = false))
        assertFalse(NativeCallOpus.acceptsDownlink(CallMedia.COC, offered = false, paired = false))
        assertFalse(NativeCallOpus.acceptsDownlink(CallMedia.COC, offered = true, paired = true))
        for (media in listOf(CallMedia.GATT, CallMedia.WIFI, null)) {
            assertFalse(NativeCallOpus.acceptsDownlink(media, offered = true, paired = false))
        }
    }
}
