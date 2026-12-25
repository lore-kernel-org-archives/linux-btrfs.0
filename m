Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798235223;
	b=Vcvad8Cev7sx75gYSqK3PMP53tGxaSQir9zJSuXlOYQ+YEpFHx6kkOFH62Vl/26sch7T
	 zjoir7rFqFisJIXu0elcg6PRvz1azsuxAoH3R8qve5kCD0CEc8oWsBNcpSaGP8RgUIpou
	 BjHS615nEF3P1veI9EcSWExXyFBUQ/ukthsQQQtwW5zMaEcs0+/yDyFLVz9x8lCz5fkve
	 NaoERPksDLBpj7zNfGxCFNRcjpeVf+0Y5T+0cgwJMh77v50M8PzIFTXSIp1no9tXmYiQt
	 yzeTX8r8OU97hU6PImKL2q0eA1wrdR1TlaXZ36PhKvVhiHIxRdtl2vUzZIL8s2gt1Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798235223;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CIL8rKtCQK6fRiU5a2t+yfs7x5nfm/Lykv3R/XcNL/c=;
	b=RxoLSE8df0bumeBl8838zDXs5Fr0o3fZ+uEvraaMwgmTCfU2VxoO4P23etxuif+S6z2j
	 5GptZ0u0uSeacFhMcPs2nEWXt+AsRKdhcePZpVaRCmhrXAW0nuBcZVVe4QbzDoUb8vObL
	 wexcdQ7T64ehfgOev4e3LLlbEk+X54hxGeWkXJ4/1PFQj5w9S6cnGkxqNrgFW6VMYj0Ma
	 slepoO/XnfGUOqpulIlZHUPAS998HBTk4+Ol+O20f/BUprSElyyENmZ0+vGvVPyjXszuZ
	 gz6SirrE0MiHA3GPyevoHxNg9bI1KxPnWznNCvXmaMe/D0oti9aO3IlycfBPEdPCKnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pM6iAXoE;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6D95606A31A
	for <linux-btrfs@vger.kernel.org>; Fri, 25 Dec 2026 21:47:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6D95606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pM6iAXoE
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4f15bc78ad7so259890f8f.0
        for <linux-btrfs@vger.kernel.org>; Fri, 25 Dec 2026 13:47:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798235221; x=1798840021; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CIL8rKtCQK6fRiU5a2t+yfs7x5nfm/Lykv3R/XcNL/c=;
        b=pM6iAXoEVEhg4zKp6CIT5n+VLuCAgEp4S1lPsKGthqJJDYRI19EungvpA0xAXTTrse
         arMjaDDSw8XvypYQ23OUk0gR7VxgyiVrP357B+nbzlLcSZEu8gQrqAC6XL3l0PvEJpT/
         jO4Q47u5dOXi8RP9urzYUJoq2E3E1EzNWOpy6o/qqV/GW/YVcuGsSc+QbMehZNeRbrnZ
         vZK0wnMvyrfebxXTUKLpUXnH4Wurr8NbQCyxO5JMyXawpvHIksKQXnMEq4dXq/HnjSrI
         uKQnG9k23LbenzRong/cBhYvX4ZUzDoLx6y1FfAhKpBSDlghIywqOFhAbJcsntBKCXGA
         e+RQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798235221; x=1798840021;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CIL8rKtCQK6fRiU5a2t+yfs7x5nfm/Lykv3R/XcNL/c=;
        b=agCjW/EslPvVvvy0gdoOwX0mUTw+NhJW3IgZwLDXsgF5g108ge0hMqxRifFqorWrY2
         Evb331mqauFf4us2rPufDEOz5HRX7jLqIlyajNXl/holE9w5HWBgdqwHV56HBPG6kTuo
         5ZMdMdfu0wk6dZZSsQMvxUvMhw8vPGz1Q5k3ZoUeugirsvTuE82N+wwE0616prS6tosM
         47Ez2OT6kMqLP8IjHEpkSp7qaGEbzKJAZdBulWC3qdPrnT83EawvuqX0r3HnDPIqj+2g
         ORX0Yl2q4uKmksMuDrRhq5UkKD2Hf4pv/RxQATPITwk6oT+DNncKAUXuvRzFbcNpLUUD
         O8LA==
X-Gm-Message-State: AB4q+uHfa2vnwKzHor2Ul2hBNAv3+Ga4mzbOxqqVzMnxLmCZ8iIeMCdS
	zL0qq8VWf0d/ZORllWXw6My0iZmgnj5h4PD7DKwPt3Fjr3vko3g8JlFuIfu2sQ==
X-Gm-Gg: AZFdTZc0StqpgeAQxMa7242MQSoARr1AdjG3vDuOYKNVvrwn5YlRWMGhQJxCoCKx7VR
	FFDh7flSeP9IdJWiLdrVAHlhW8BVq1n67HKybbG5Rw/6kt2uw1BQ04hqKG1tnNp5Sg12eOW0+X0
	fihEf7DCrb5lYOm2fTHkC0dJAgedN2UBppks/Am9XsDLhLCSGpTAWo2Xwv6Aku1RBIDNQqlpUvq
	Mpz4yR/MuNS3nYOkwcnRlMttX2NbwILpeOdNeqiMuEsLx7sBz4OeN4O1Y1fyo1zn2vZrZPraw3a
	k3Cr278E7YMOgPcut7D7+3agqhXCloqK7+KAVH3c7+ZxdxY+YJY05+HuaJ5US2IiUse7aZSzkOD
	MCgduchg4xvcq7gUn4id4X9J4v0VFFxwckiLitfoMZb1bfo4K6CNJ/lWpGo8MAlysM3lnCOXuSS
	LaJ3hdeuSLjLgwoDdkRByqQM8ZBxnxT8MPGZT573FTzmveNYriAbByhCog6Or5zfFY7XbT35cOs
	6b9acwO5MC5dIa7QtkmxYiCO/VFbcbYirgrI9B6aecZWZq4OjaAR2tj/siCi0lZINq6PGvLUhxW
	ZqWIWTbiCgG7GfgbXyuaey8ax7bF0X4kzbfQ0x1eJlqbbWM+fnnJUeLYJ/obd4hk7wJQmr+iV3/
	wtu9Ti4GQrDHX0mY7yBG40AdZZKS5Jgg/AXcI6YHEDw==
X-Received: by 2002:a05:6000:2210:b0:4e2:b959:d45 with SMTP id ffacd0b85a97d-4effe7bd249mr21321182f8f.29.1798235220936;
        Fri, 25 Dec 2026 13:47:00 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db27:1200:9ca3:21a8:6f8d:2bec])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13c5eb94asm18995975f8f.43.2026.12.25.13.47.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 13:47:00 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: Qu Wenruo <wqu@suse.com>
Cc: linux-btrfs@vger.kernel.org
Subject: Re: [PATCH 3/3] btrfs: scrub: do not write P/Q in a read-only scrub
Date: Fri, 25 Dec 2026 22:46:59 +0100
Message-ID: <20261225214659.298862-1-caberliner@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <de56a40f-14a2-4bf4-b963-80e42c07399a@suse.com>
References: <de56a40f-14a2-4bf4-b963-80e42c07399a@suse.com>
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

On Sat, 26 Dec 2026, Qu Wenruo wrote:
> But still it's very confusing. Can we just return 0 instead?
>
> Otherwise it looks good me.

Yes, but a plain return 0 hangs: scrub_rbio() waits for io_done if
finish_parity_scrub() returns 0, and without submit_write_bios() nothing
completes it.

In v2 I will move that wait into finish_parity_scrub(), right after
submit_write_bios(). Then the read-only case can simply return 0.

I will also drop patch 1 in v2.

Thanks,
Christoph
