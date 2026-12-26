Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798267695;
	b=nm5++/o3+8K/69bkbXEmHvZKiAHShUM2yBMrkmmi8jhS6zUxf7AB7uzuy1EU26z7u99m
	 +LuLXVfH/ucPIdSX2yedclhv7dirKrXCTdt+QWP1ZRE/xoqMyAgtP5HnVV7ZYO9zNrHUu
	 QoKJENuNZcFvn0RdJ2r6IIkvNe0+uGgYbXRtTr8Dr7CzdeAJYJoaRoZ/nmIvsjfWMb1CK
	 gTzbzxkH6Qsut8BxfGLIBWV03Ahu32JkEhFmBwK29JkyoL11sbsrkM99i0QLsMpe5QMab
	 LxUn6D7JGfWp+2P8wCdZfAMuByVVivpDrWXxnclPK8xYm3ZBF0gqEKbdksMe8tDYhxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798267695;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=S7jErf9T15GLkHioI0TsQXdYgTBzRNkCeS7KZF5YnxA=;
	b=xSqsIV+AurN4DIz6ZqHdq24MKNrMqS7y9MvSwJLkkQ9XVQ8HKiAWB4lYgWQeLB1IkYoC
	 MDSWg3/0399Zk6tf+Xt5ZfGDefvpINqORKKBoD6dYTRnsgCen2kF859X35ZmsvaE/kDbx
	 pXDDX+pbOFRrr3AL2PIy+SrUO/Sl5T1OJvY6uBxCvQ80Iy4fWg6n1D1eE9B0chyL2yHjO
	 DEp5fdZ8zbEKqPh7k3p0mVNZDyZYSurFlFu4J6Vh/EcWVm4YpLZiJxpEEhHWL2rglwmKx
	 UVezUBPgZVWtoD8e6BJaY4JElmxJruV3jYV9UdmnYaTiCgRXjv4o3pRHoGxWbyGmpMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="LP6f/GA3";
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCF45606A31A
	for <linux-btrfs@vger.kernel.org>; Sat, 26 Dec 2026 06:48:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCF45606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LP6f/GA3
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so35342735e9.1
        for <linux-btrfs@vger.kernel.org>; Fri, 25 Dec 2026 22:48:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798267693; x=1798872493; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S7jErf9T15GLkHioI0TsQXdYgTBzRNkCeS7KZF5YnxA=;
        b=LP6f/GA3H/oa8xIRWEk6T90XJEFIXFwVxP8dhCf1noBtQ04OQkmEJ7yI3tyn80PZ1F
         qucHU0Em2MIU0Xpf7w5xdz4OP3lp3yrIMCcCGg1EHSdcrvx6yigTgGsBVHwgCgNqJkwC
         ODYEPO6t7SCHGMZQrg/F3/b2bTUYHY/332/CvYLSWyjAcRQXdPSNNqRb8z8VUr7UK+sz
         /o2Q+Of2QaCh4qstkpsE0QEeJMNGzxgSSjJZQUV173sfgUD7rvk015tYyc4cXeyZo67m
         TF8ekQddb2LZHGhQ4eVlJYu1EA+tz/RoIgKToLXPtaKuTVKswD2BMWcFRwerXYLQy64b
         9CNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798267693; x=1798872493;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=S7jErf9T15GLkHioI0TsQXdYgTBzRNkCeS7KZF5YnxA=;
        b=nhMiQt1DYjovz3Td6HojAcEvSY/1i/KjXIJezQP596dUOvUg4VgV3Eu3mVLUr8o6ne
         QRafiWkffT68AHpwZvUn06JN6h+DPjRU1u3fYU+uFyVcl+fUH3bdXgjPk5zgPxUBDgay
         zp2qHZqVZv4lLTtfUYOE5nkZAgO8TPkO2tqkmtie+xXB/yXmsyFsG84tHiuCWpzc/ODE
         1r3ofeaW40GxkNx1S8L7dJtRC+eXQM0DE7rHMsuNb1JfzT+rhtg9CTkLEwAtaI5MTuaT
         oeIZRS/qJl4uXuym+Cs0zksNjnh/1yWKdSYYoyml3kopUS06c4/jfKwTCaH0uYjUaKBo
         x/Rg==
X-Forwarded-Encrypted: i=1; AL+hErELlCXa2fkA3N0A1O+GuubaW8uWiQJR0cGIQAxst9WvjfI3+6pDmOKridXbGzX60pNAGzqBEtw9Anvqyg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHiJ3HzI5ooKoybjuYsSBWEeiVlBpKVUI80/5XyuEbeNPqo+8VN
	OlDWMcLIpU/h9s4g+sv9yyl9edIekP36XZlDc52p6fvE4RZlvQEhaBdDh+tx0Ggd
X-Gm-Gg: AZFdTZcmbGeUKHERAdDG1DPtyE3LR+02CZbzoRo3MvJk+CHDsV17RTiU8jhy10R7W4W
	EcrKK45qJNgYrm4spb+NfJjy/UCPXsYkmiMBBrHn/xiZ0zo/EUHYCk4O9OcVZc7t69j1J+fythU
	BCZB/pfRWdbec8ew2JN5S/ncbisaGYJVru+c+KZlDLwyfOt4nOPTmHb5n1H6KTsNgR7t9YvEI0M
	hPkzYi8Je38qfzSvamfvehv8wrjIABTQi9f85r1755kEnY8glQVIwebj/Ky9C1Sh+vzTD3sI58P
	hc0v27i4Qi5U53ndtAF1ZTYOUNXyOr7qadtNjoecjMlHvowCsGP1f1RhZmOkbrbeq86HICrrTva
	xCBAKfabHcAjTMUkj+rQ1/MCoSpAAYEVbwxIPMKBDFfigktJI0af/xgNaHhKgF8nrcO+/JtWOJT
	vLUX/A2tCDtAWUtR6Mejb9AY44RqgoCtuzNy0yinHglSndCLm3FguMKEYVLMedfKVe+hY1QHnMv
	4xSPtsdwEPfWCHGEi+abTbNha+8WxiVeklixdPCialdamc/VlrKpuJ4EbNERfwhn1h8YtPiP2UI
	Byqwb/YnJ7NPPaimsbfn6zVJbkAxiOt1zvRiABNTD0J2JDknUHFVfcWzCQnqUYKHaXcXM8Wksq+
	2hnxPuU7z80+SeR8J7ng2sqG/LHcTyw7vT7ZoHF2ncQ==
X-Received: by 2002:a05:600c:42d1:b0:4bd:b781:bde9 with SMTP id 5b1f17b1804b1-4bdccf5d10dmr176586245e9.13.1798267693017;
        Fri, 25 Dec 2026 22:48:13 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db35:e900:eab3:9fca:8314:a338])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13e2bfac3sm21488836f8f.39.2026.12.25.22.48.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 22:48:12 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: Umer Saleem <umer.saleem.lke@gmail.com>
Cc: Qu Wenruo <wqu@suse.com>,
	linux-btrfs@vger.kernel.org
Subject: Re: [PATCH 2/3] btrfs: scrub: do not rebuild healthy data stripes for replace -r
Date: Sat, 26 Dec 2026 07:48:11 +0100
Message-ID: <20261226064811.41427-1-caberliner@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <53e2c2dedb3db2a8dd4f4e2d05cd5976@gmail.com>
References: <53e2c2dedb3db2a8dd4f4e2d05cd5976@gmail.com>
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

On Sat, 26 Dec 2026, Umer Saleem wrote:
> Should scrub_should_avoid_dev() be called in the extent-sector read path
> as well (stripe->sctx is available), or is this handled somewhere I
> missed?

Hi Umer,

thanks. From looking at the code, I think you are right: on RST with raid1
or raid10, -r still reads from the source device. I have not tested it yet.

It looks like this was already the case before this patch, which only
changes the RAID56 P/Q case. I will try to reproduce it and see if I can
fix it separately.

One correction to my cover letter: this patch does not only matter for
sectors without a checksum. Data with a checksum can also be lost if other
sectors of the same vertical stripe are free, because the new P is then
wrong.

Thanks,
Christoph
