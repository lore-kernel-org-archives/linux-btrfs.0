Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797641922;
	b=ho/1cQujXhDKHr6ilFx0KV6Fa6Z5guTT/1tFquiyc0674MW/RxEG93UIORTiJekYUIaX
	 XC4wpYwzjQEQf/RJ1kSkV745rZsvXkHRDTu7SOznwrsqWYYPnLGAtwMF0Zr5Gse2IIpWe
	 k9+/NQdDAWdFBzceF93tof6yweFiw1+b/pKKm6QMKLNWkAK4xp0T0P32OE3WPtVKAXvgO
	 xCChSRtBIRdBqia7RwTMi8MpL+n8WPuOXwb0rhcvrZCn8IeBTxIQifKDA+1O51PfdA76R
	 FNjvtRf8ywbc9jpNn3BqQ+izaA110+CvnHLKuWscF2Rf2la9w4kcBmQxr1hmO6TeX7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797641922;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WLJU0F0OGE4kdZqZqvS5+y2e+oE9hrhj5kFT7w6IzFY=;
	b=0jrjksv5F3B2vTItfJu41+pUjIHHuhxwU46EhOTaFFyXsTrhFP4Wz05bJkJwhKYxhRXW
	 apMGcATr7fhIu9pIBBkPZaLzN5vX9398mcMC0erLynqXHttNXnghYY80goVQ5Qlunpik9
	 ZXziVYMqL/DvlAxRnt0X7psal1iS2fVID6/bA38/tWknh6p2OJnIOE+fZaG/G0qY2bYsL
	 SA6VeYU4XmVw+GhDGoFhQOExPpYku24qm4v7oTy/O0Q2zLxgsIEgZ6J+1sRlbOJOXjfDB
	 DM4iE3Wg0uKOZMRk00e311NwIxGpLAy6EUZ/HL5iumobzcgps268CAvaBDgsrYkI0vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ibkTcMUH;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CF90606A338
	for <linux-btrfs@vger.kernel.org>; Sat, 19 Dec 2026 00:58:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CF90606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ibkTcMUH
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-949589c1495so225913785a.3
        for <linux-btrfs@vger.kernel.org>; Fri, 18 Dec 2026 16:58:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797641921; x=1798246721; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WLJU0F0OGE4kdZqZqvS5+y2e+oE9hrhj5kFT7w6IzFY=;
        b=ibkTcMUHNW1CMVy3bc+69piySJTZrNdNcOCAv+DwPXleJ+5IK5TIbu28QJZFAK58Wp
         Si1ycIMD+Z8GceE0ud7N5BmLEphJjTbPgyFTNLXZESI/Dm5ozhnphqHDmdkjFjEvHKpz
         cY8oDrP9BBaj007FopJFDwX1MLarxNAH1JaNQ/4+XjU0vCZvSaUWaN1+hDf9lrZXHwbX
         6k+/oTLYT9z8YtN0d7NV94kyrkSAojIvAUbj1WFozHPaGMhzo81WabNGGdsX9sp70uBZ
         ofJAfSK2/13pz2MIx3r0CS5yJZ+PXtkGarrp0iF7CcnRk0u6v8JK5SOUQ5ywkpuRg0mB
         s9lA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797641921; x=1798246721;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WLJU0F0OGE4kdZqZqvS5+y2e+oE9hrhj5kFT7w6IzFY=;
        b=aGGv2vyhxa9jjKEbFGjDZoMPgii7Oo9QKqm4sOl0RHfCebltjEZym+SfP3VLnBsDkl
         lPAFT3jpe0LNWVVwIkBpLn4ZCR671ZeYnvNQMDKnRumLCIMsJx8n2Z6MNEHxbiN6nLsa
         PGCsJFqviT1ZOA/4lC7jHj2KMn+igp6UdxhjCXSBh0k+XpfZxO+RsvMd56+wSO4f1osr
         JTXeYljz3czIBElS9ranVJftyGS0cOZP02yj+l57Sucmvruz+XfDdRDnrSxRzfkCzOde
         tdfG31eG7MRk0rSNWBPN0ozWQDj3G3EvKxHYH3247QtvpIFlohnW8rxGj+ZOI/pzR3sX
         5+5A==
X-Forwarded-Encrypted: i=1; AL+hErHquW6n5KQArirWVv8a1nkxS4KA8AkangQZCe5pMXeVZESN0RLrTl/jlrzSTKeUkMbHWxYMRGxag05Xxw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGRYKHn0IpMPly7sZwAYXBuswGJh2ZpJtXnEC/6X2y8PfFoQY3c
	XBJf1cy5m7otsfeNULNHFKxMDi2faIy8faFlsBJUvQsUWQ2vRP37opEw
X-Gm-Gg: AZFdTZfaJhS154psNRIi2Nt2F4f4E9GUkakWpLwQrSXzlg/5nlk+1ihLB2nOzfREu5T
	zlkO5Slp5wrc6hwx1+6Fh3T7cNnnODYH/C8T9PO1zmewZRmaY94/856rhOPrZiFVIdOS33DON2T
	5BWZYT9FMGPTg/ITwZYIXpXX1riYdM9BgPojA/KTplL0mTjVxOddtTzGlvqDGckj/vv2XaivjQn
	EOsOA0CLy0mW2tsWqigLi7Qps3Vtqq42N1m1y9nYWwoR022p0J1skFh8MJVvbIfZ/uCSuE5/9vW
	dCI2w83RvIWKaCxpZfEAK30y1qKTqTyuHmj5wDu0qqDi4A5iMgX7JPHp6gESwSjINvzh7JTQCUP
	9/bQepL5rw0zI8wnmnI+kJjAcIZEkAFK1vQZlCUMc6agjKjYsSYq7XCl8B2LGCExKq9Zh6IBb1R
	xI3TtaF2u6mHcsvS0OM9V7G7/7WlslUM1oa1Du3HMeuA6lWAZJbJP4Xsw8eZ6K+QvM8dHWoN6Z3
	nBINM5g2CzqmpIawOrCMsbjpsaeY5TG5rzD0ofmtW8wtpdf9a54vfFC11XolcN24gxu0o4jarQ1
	o7/ycx25wCaPvSXTbn+HJBGOD1O75pXm8HPxAkrC/VSUnleqopTAZs2D6UDXgiVEBpV+mHZC9cB
	F1XqFC+p7Xdu2Ip5UMkHmUe45OYlFED3DScAAEv+sxOJhxI91jCoDeFUeAA==
X-Received: by 2002:a05:620a:4711:b0:93e:bcbe:f709 with SMTP id af79cd13be357-951dd5b703fmr59852985a.16.1797641920839;
        Fri, 18 Dec 2026 16:58:40 -0800 (PST)
Received: from localhost.localdomain ([71.18.96.12])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951e01cd4b7sm17006985a.40.2026.12.18.16.58.39
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 18 Dec 2026 16:58:40 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Qu Wenruo <wqu@suse.com>
Cc: David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	Christian Brauner <brauner@kernel.org>,
	linux-btrfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] btrfs: don't drop noacl on a remount without acl or noacl
Date: Fri, 18 Dec 2026 16:58:36 -0800
Message-Id: <20261219005836.91495-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <0694a7cc-cf2e-41f1-bd5e-4dbbda284178@suse.com>
References: <20261202002243.72027-1-evanfengff@gmail.com> <0694a7cc-cf2e-41f1-bd5e-4dbbda284178@suse.com>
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

On Wed, 2 Dec 2026 14:01:44 +1030 Qu Wenruo <wqu@suse.com> wrote:

> Will push to for-next soon.

Hi Qu,

I do not see this patch in for-next yet (25ded2c60db9).  Is there
anything I should change or resend?

Thanks,
Yifan
