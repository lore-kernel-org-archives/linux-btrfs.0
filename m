Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.186.205
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798404156;
	b=M6qcFuCUvrqU6QfCV/IQ29pFjOcYCEIZOc99/BzBMcxJwh7uBZhpzBX+DD6JINASHfMn
	 ErT1+rfhoTujaf0gltClFkQze4GnaNpQS2IS1r0Zr+4iOK3rXGJHFRAjPdn08FFGACZz3
	 uo77ls7xbf4CRkjlSWy/9kCz1CpUp2EGoM3mJxQvvWhZcKxrEGMb+8gT1z2Hcmbe5B8of
	 CxQiwLdAzcyqa9hNrAEdkAAdpvgebiBhHVAGKsmJUd0mMWw8ji/UHPxrt+jDWdJhk2RRr
	 QL6e08ich86PfrfaA8ik1zYf6Iy5ydKF588WXsaBWUDZSxEtfdQR6yBjDrOhu+uqWZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798404156;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Date:From:To:Message-ID:References:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=gqyJEpL4HWdWPhg2XdvuM1JNzVgltiFAYnPRPCHShGQ=;
	b=EhY0e5AE6yQwZy0vix6QADWDyh9fYW8k3sOiFDniasaDH+XDFm53CiirdaR1wbGfAApg
	 ZP1YxkJ3ZDybYxv96WP4K5NaDInXxuGDpvOt3woONwMc2NElynQYGq7lstCFXU3IsGx/V
	 aRB1wsqlGzO3hVS9ZjpOvZrPKst1i7GaKoK9wQ8InxoL/mQuTzenNwb3WCFZjaOdr0LYh
	 ojomZ/IR0IuAEB/Ch8dmQGont3Z1RXeh+YEMqkQDh+4+I8nxHYSR+AoxP/3YIyTBbQXIl
	 vz9uhl/k03WFsV/Y4tSIbT6QhRSNeDbvf/QMHcrcBtrlT4nVNW5VzbsSFnAAb7peLHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=d82uXHl8;
	arc=none smtp.remote-ip=66.163.186.205
Received: from sonic310-24.consmr.mail.ne1.yahoo.com (sonic310-24.consmr.mail.ne1.yahoo.com [66.163.186.205])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D0D4606A31A
	for <linux-btrfs@vger.kernel.org>; Sun, 27 Dec 2026 20:42:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D0D4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=d82uXHl8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1798404155; bh=gqyJEpL4HWdWPhg2XdvuM1JNzVgltiFAYnPRPCHShGQ=;
 h=Date:From:To:References:Subject:Content-Type:From:Subject:Reply-To:Content-Type;
 b=d82uXHl8yR4H44eumpuOqif00RiJPHfCQmMjx810XqPFRyjqdrOQcRkyMJXoY91dXk4YPn1DQoJ
 5P7DP1DllUTKS9a163bqiKynZISyB1Y7QmXkxkF/l4aiCD8G46JbNyYHiEEBOKW2AFyoUO+Dx759A
 7LMgUNhwjsQPWAmsMpF11zmYnhgqYd0WsdOtPU5Mp1GpwghEn2zpojvFCymAYUkZ9BLhWVZIG/9Jx
 wui2RS17OEPxQZ3G4RJFAeJ9kKwcK/K/6fp0sHjEcieJ6SHfhqDN2MAVwNSFlv7/PKdOjo5EdS/+E
 jp/eOiSYHmwJ/Lf9GUpyI3GImBTXYwYHp+IA==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1798404155; bh=XsS9BbF+UtMHlifrc0qrjVQOmNF5wH1AtChUA8XmpKK=;
 h=X-Sonic-MF:Date:From:To:Subject:From:Subject; b=uHZYVub6y1pKazgF6sD9G8SwI2s
 fpZ6FyfCalmhBN2cxl8hTeGR4n/6oDqhaAtC8isD0828xHKKBFG8+4LIoxCcVUpBJhMcoYeByPTvG
 6IkMmCin8C3dGfnm4raZWfFjRiwBR5yb3y0aCwxNihL+fUdQ7O3vjSjFX6bYacQYX3EcKk8J4R3Bw
 S9FNmW4ZfoySrIXPElrKIYMORZWTIMyiXt3UNZaf5/7EDiHrMcE5Ssdochw9AvNM9u/QN+iTjH+43
 bNKVgF6T1Q1HXKfzQluTYO0KTTHX4yePD9uvOxVxKRLgqRHil1BG+rtMYBY75HhxwA/lLfZiHmGub
 8stWdkQ==
X-YMail-OSG: FtfyZeoVM1krRv_eJ0GA4cY6v._yjHfcMY3YPtVXbtgSKBUaJVdFZaOYmcIzgdg
 SHbMvCj.4DFnvz5F50VijZDeCyYup0blSrc9OZN5xe.Mwqc7yv4qSCyvR2tZk0CFiNc48E9B9o.w
 mP.vDc3dTrjnBGZB.vRhTMZwVwtWp8n.1JVeJnAfbuUg3GelpmL6tJ3r2EE.v0wC7V3ov.ZMzS_N
 Ral94otdRJAu9tklAa6Goj7nxxgAVNSWLYNquXunMhPjcNNyD7PqZU6wO8noSHO_epELVm.yrhDl
 zG7q05sgO.ebeXI2Rw17qTZh76mghInBV5gMGt7ZYe5XzA6.2IFMMJs0MxcuamJYRoZQZROQO8Md
 rOvvNMibceiEhFo1mC2ocASbJVKCeoAhZ_1LTA_Gd2JLBW14oAzMj8SlECNw17CTGVH1vkS57AYm
 BhV.97JPzcDwBgfE_JyKMXHsReFJ2APk.FNv3JcpBXlp3nFY3ZeVXWapj5FOxYv7TVQeEk9PjI1b
 lwhhV36ZzIeVcW9TpNw3fjBhqriRQTBaGXrfqrUDQttC2qMIM3sEmNn4xDZOkOyBEvwybrzZFo7i
 _7x4vIJDpDpYSG8_l_0lVZT0rx7rb6kByqpHVq.fJl1ldDGLi4G9X.wQlJGGDgC1zfTpweTTANmz
 Ljqh5nFIIihijp8DNcfV6WD8nADHZ6s_uYEEQoJ0_xHcqufcwp5Agdk56i_ZMVN5AXEu3Yf9kLGA
 CmEH2QjZ0Ed9UorMg5I7gD5ztzKx81UjssRyctaY6AaWfrI7tZ4uKUDXUA0oVTJ8.VAQrEDIw0h1
 4ziEeIsY79iRe34I90QyUJHPifmDNiLNPwT9ggtnU3P1ZurwQ2DVsVNHOTGHTX8lwKO_bSXlkdNq
 8DBZKoKuJOPHqnmv7hz4qyjXVJZDQEvp7nSvOV5km1d9PwwCKs5t4Z9Bs6ZqoeinXeTjHefQ_t86
 J0slYrmwekSB9lb4_CAKq68pu4EKuAB1blQyGFuZjGW9Z0m4JKC3.B9RWbUaDKGnP.a90Qf5kwpa
 t8VuVO1_iL5_baRc51HLykAvd9TRk95ejU1nk4pNbTm_0GZM4Bk8JIjBClIX6U51Lcyt5lLm60G8
 Ny5yMLrxiR1atSMQz5ABKQRhVdVIkvcPuUn3weV6p7yZi3NE_CIwTCfmhTdzJR5ieic7E_L4zBRO
 gra.kI3OlY2eS_Te9CGyCtk94WrrwPL48s.2UWK.9iaJTg39bjYa2lfntVpNoMkdIJbOn_rx9uTN
 Kth3B1Fb_raf1fltMv0f47fd44NIAx0mFCrmbqTIUy5eI8FqcJVqcFsAgUdFjBfqVgwyiHlnSUyN
 kkT8BMeiDxOSvlBHAtFxpw9Tg6rti0exB0jny7FQgQE0EhVINX0CQFmZvQX2DDglxp3n0jM8zYcH
 W6mZU_8Lpf0C.NebwmkDfe6Mbt8.NqpG.3f6z5Vw6cerguMgS5s6LGTyj46Z8fCDzvv0YwW3IliM
 aHhEtWc.t68SKlF9OLufNrr3_VfACoxnMwSxILOhHx_NnqtreOhisZE0nrT0.s5rWy8CyCUSzs1x
 PilwEWj4L347lQ_Xer2NEvwORC8ekuA29PCuJhzL4mcYw9b9139O.5oPUGwKnTIXS0mZmG1FwudN
 89JV3kIclmdxntvopAEQLP1t_LUK1OLhW927QyOvDvwb44OgCyKJ1NP7qio2ljLwfTujy79XOMaY
 65dtlbr_Y_vTkWXu7PDirTdn7ASp42fA7AFOp8kM8ZfO3AxPQj0u9PSgkQrBu.CFMfwHT34l59P6
 Z1fWTKZhpMIenUhxSXdlaeQQYfOy7H4_wqiHKw9.WbEyoqLpisAVAqUCdfAfY9acy_POnznUkRIF
 cnwwy9zjxA51i9kTPDEnVMZAKSz3RcJ3URsLuuB.NgHEbCZqyYoP2JOjfPkA1k.3FGQx_yhYQ8Kf
 0H_xJn09TC0jF7ww3nkLbtcPer2CFnVJpQZmr.wefvIqzMRHbdINKVMMmOx5pidfXjkpwXntzeoO
 MJVTe2QgoXMrHB2DcLyySZVDFEqsXR2r0tmWZQlcxbQiIFel8d1WH50GjvJNTVld0t5d6WtKSKpT
 HCcBlylJgp8rp67pKvLXGqarh_6lDX8JXSJi0hPDXXPhXlurfezJzPQQSBsmucqbPOxxDVpzYJzn
 j1BRPcSil6VmWhuyT_vJGajCBwjOf7Qr7KUHm2X9esDG7PB5HrUvjqn4A05dBKmQx4DPgAYnOx9I
 kfgk-
X-Sonic-MF: <ssnova12@yahoo.com>
X-Sonic-ID: a7890a04-a836-4e73-a8d6-3764bc5ad5e8
Received: from sonic.gate.mail.ne1.yahoo.com by sonic310.consmr.mail.ne1.yahoo.com with HTTP; Sun, 27 Dec 2026 20:42:35 +0000
Date: Sun, 27 Dec 2026 20:42:30 +0000 (UTC)
From: Brandon McCool <ssnova12@yahoo.com>
To: "linux-btrfs@vger.kernel.org" <linux-btrfs@vger.kernel.org>
Message-ID: <918790271.3339738.1798404150939@mail.yahoo.com>
References: <918790271.3339738.1798404150939.ref@mail.yahoo.com>
Subject: BTRFS Readonly - Fedora 44
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 YMailNovation

Hello,

I have a file system booting into a readonly state. Troubleshooting to date is detailed in this thread:
https://discussion.fedoraproject.org/t/dual-booted-nvme-fedora-44-read-only/209011/14

Ultimately, I have a Samsung 970 SSD NVMe that smartctl says is ok. But have parent transid verify failed and IO failures in my btrfs causing the readonly file system on boot. Memtest86+ reports that one of my RAM sticks is good so I have only that one installed currently.The bad stick I left put. My SSD is backed up and ready to perform a --repair if prompted to. I am also willing to refresh my Fedora 44 OS.

Thank you.
