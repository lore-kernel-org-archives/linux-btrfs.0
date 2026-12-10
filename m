Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891895;
	b=nGCjMakwcVuSPEdN1KMGg0HwNzefWTmopNpMVavwJO8r5i/V7musnHoZMeceRDEvQcmf
	 qhGm5TjSiMdXsrhUEOBDTmIy2H8vAk2dr5sC5ewIfTneg9u99kDId/aLubPAGHxapNU8Q
	 qBdXJyaxj3ochW3ij8s2sp1pFluDCrwFYb3PQVT1UWewXBZU1fUblb4TtCczaF9tu6fKH
	 OBQ5bBnPT54YDlDclzrcIkRnBG4vV46Cadje20SdiSIenDhc4uN0Cu7fDbNAaH/ZKNeew
	 26EW4nXGeIylrONHh+syvWKrShaxRV7yGT1rW4Of9m71O0jixKBpUyXACRO0KQvJlrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891895;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Zo7aTcPrE98/q8JXrSnHnN1CtjBDKBIWN/HnJFis4HI=;
	b=krevsHAiS2LtasFtQByAr7RNlQboMCx4YPeNTJjkhoIXlvAzbl0v1qYEJ7W43TQvZxkC
	 JV1WOaVAhHfRR4n5XEriek4vWO+iLM/pFqaEp2N0RcW6wVDDVn2rm/Lzv1ceLH+a6sQl2
	 iXylZcpDLheW6MDuiFmibKwRiwEPkuSPDONwJAkegxgfCWjV6LXZG482IJKCLuXlguIGa
	 OHlcw6urqTF1cE0udJsZBj1ny8/uQi1ztW86SyXAy2HdJ57rqqNDfl2uI029ABRDOQXli
	 uYy3ytuJI81sWVIlGAdTUuf2L/jY8Xjbp7f3VdCMvhxbJH/tl6LwusRObuy8eO6+9pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OyXnNaKO;
	arc=none smtp.remote-ip=74.125.227.199
Received: from mail-pi2-f7.google.com (mail-pi2-f7.google.com [74.125.227.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CA49606A31D
	for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 08:38:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CA49606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OyXnNaKO
Received: by mail-pi2-f7.google.com with SMTP id 41be03b00d2f7-ce14f6ba48bso335799a12.1
        for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 00:38:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796891895; x=1797496695; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zo7aTcPrE98/q8JXrSnHnN1CtjBDKBIWN/HnJFis4HI=;
        b=OyXnNaKOuRbCuWQk7obKjTJv0I+HaIgl6zm6/8c4JqHdAEtoADx5QrXr+btX2kQSts
         Yk0GqQbruB7XZVDNNwuVB6az2ERCI+7zfYR1DjOGDOmJODimiYkrun3ULJbLg5qPgzUa
         Zp+3kl5N1rMRFeogtHt02LmzoJATCdFxI7Bdx4qHqI2NKbesecJp8GVb248jY2ZJ6or5
         kf7v2UaWZ/SCOH50DMiM58mhxISaYQ6jdvoBE9qY/RDZFnJwrE+rc6nykZSMW5S5BS0R
         xprb4XpEpJNUU8QOk4yYbnG0Q2EJUWsoqYp+1HX+s5wytPFLXmXtAsrvz0iZR+mng6mx
         3V9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796891895; x=1797496695;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zo7aTcPrE98/q8JXrSnHnN1CtjBDKBIWN/HnJFis4HI=;
        b=DlHWviCctiN/9vK2OVf6yR+D1Tk8xYsRq1ie2488J7Z8QhS1T59aXJse51bWW8Np0M
         NKEhi0AIndIZ6H5Fs6lj+0PqY8gG3SP5VkiFASRpobagHShTignDLQFVp0WTIqU9NEbH
         RBz549sGVzmoWJCQBQ7MB8e31x3u2lACR+WDOSl03SJhL5e4dObRpBn3NpY4/3Ntb27p
         w2U3P0Q+GvmVWrWm7PAduvaCDLm9Qyhk+2LdthC5sxR22a8GI23TDfR5dCfzpWwqynfs
         RPBjltiVCobzYnSbqajzNAwCPRst4NnzOE9v+5t8XZmgRjoRPje8W4zry3QljAvcKamK
         nBnA==
X-Gm-Message-State: APuU4Z8lGj7C8HiIWj5RuybE8yhsZDvHuu09lasmn7qfZ6ghE7Xu5t41
	uQrZDTaZXvTSaJphfekIM3RvAEO0GPkEPKu/scrr6n09Skm9YLo6ht0VmtqjyPbjy/bZQrRQ
X-Gm-Gg: AZFdTZctWerIjGENikwYLmiTdEbRyRDhQKj1F0awslEDZdE12syY5FXK063sF6Ql59D
	itnWPlTjWvZ6cWhwICe4p3YzkkQbVCjAkkn1ia94ZW6q7h+oCQK+dTpLom1ebHrZE+vHNRzUSxz
	p1qYlFM9Y68n9yTT+4vz6vPRX7ZIYnfp5YSZo3AKj3LKJCzDnGi+BvynkmKtxS46ozyn2Mw6VQt
	IaMtCMRAZpVKhCwyTJGxmPyNA2JfJ1S0JPHQ9kkEn/8AGw5kgwCF1e3U/cJi6+mL0oIyw1ezFZ5
	oLQiTV/+22pf1unLHjfLmtrf/qaBgNMIEJzrg3FELyoxAalGPZTsxCCvhHaeIIyerIeQyydwZeT
	C8uApI9XsFfIhPGIy5VMumng2ZZ634d7/I20AR9Vgv+CmUuIpWryA/Cj9CnVYNBYrXDVnDE0MUO
	yxRLbcGFP7Tch39Y9UTf6K3ljUVZeCt/MeZxdIDn6k0iRGASi3t2IcfYFP0DwgNWxdkuOcmn6RN
	Vp+DQfW7RG37nKJCx/VLftl0xKTTeWbE+QTysSKKS3QlgThGoI2D5drlfvOu6O45IegCDNo5jMW
	0Ybtj6NkDmlcQEyL6JywIVGHYG1N8+XK9HVHoa1ZJ1a2NBDyByS2SzuN7SB8MjFM//dm6n64pvv
	uL957CdI1IPI2TT30xQmC8G9w9byv3LHkKjM7WwzB4oVanMq805AtTwmVowk=
X-Received: by 2002:a05:6a21:4910:b0:3d3:ae40:51e6 with SMTP id adf61e73a8af0-41c5c8ab18emr5436152637.26.1796891894200;
        Thu, 10 Dec 2026 00:38:14 -0800 (PST)
Received: from r2fuzz.b903.lab ([75.127.12.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce17475406csm2972095a12.27.2026.12.10.00.38.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:38:13 -0800 (PST)
From: Yifan Deng <cucdylandeng@gmail.com>
To: Qu Wenruo <wqu@suse.com>
Cc: linux-btrfs@vger.kernel.org
Subject: Re: [PATCH] btrfs: only create label sysfs file after everything is fine
Date: Thu, 10 Dec 2026 16:38:09 +0800
Message-Id: <20261210083809.1649784-1-cucdylandeng@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <ecef49bf8ffe2415354fcb815e00d0dbf9a0ca60.1796880136.git.wqu@suse.com>
References: <ecef49bf8ffe2415354fcb815e00d0dbf9a0ca60.1796880136.git.wqu@suse.com>
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Qu,

Thank you for the quick fix!

I applied this v2 patch on top of mainline 7.4.0-rc6 (07aa4b02beee) with
KASAN and BTRFS_DEBUG/BTRFS_ASSERT enabled, and verified it against:
- 500 iterations of our single-writer mount race reproducer
- 500 iterations each of 2-writer mount and unmount race reproducers
- Functional lifecycle checks on /sys/fs/btrfs/<uuid>/label (creation on
  mount, label update and persistence across RW->RO remount, EROFS on
  read-only write, and removal on unmount)

All checks passed cleanly with no KASAN reports, warnings, or btrfs errors
in dmesg.

Tested-by: Yifan Deng <cucdylandeng@gmail.com>

Best regards,
Yifan Deng
