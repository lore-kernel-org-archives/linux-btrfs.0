Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797975846;
	b=FqlPVd0LvSOgIXnD8d6tS3qXUu5Ds8Gu+im/lIrY82ohNh3tbldQ6nckETVH1Q6mcNm3
	 +kU0oiL4WghzN6vrYeMd3S5VbfOqthDg8ffK4bgOREFCrKcfOcZOrSkwEPn9FxM6WcIO/
	 jdhoIjDfUPr2qDxMseAn+8p4f2Op5fFIPV2gPTf+DlTPU6ice9xV+kWtRXuNGNUl7PrqQ
	 xusNLnX9iJhLResrwsUOgWGKBDB31LJ0RaWLutDAPM7+dEUNHAE2iEzUBH+FjqaR2EsLk
	 Q2dfjiDantdW4gLZZ0gIHB+Ko//7hxomNjy22QxUaWM4T6DkOlCRekjhz0SQdR0cu1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797975846;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Icv5TanGXLch2bojA5ynkQbbLuSfPoOdEEZgZqUuVSI=;
	b=YSvNZ/InxG98/nfZSwcUTxFJLyEyAaCqRVThnyGVk9RfV7PIbAElTLBuCYsOEvotJw2v
	 w9NO0R43DNhurUXNZsmoKfgZWQ45UVox8qfTtdqyl1w1BV369IOiH+EjAlGYGjOwK+OLZ
	 7DVCaivYsoGW+u8MPB8srYB2BpJStEaHF1mi4zI2H4rCu0sP/FGA7Hts9PJ20uFt7Mu9j
	 ife8pe+b763a1RN2dj+o9lla/OpLbqJ3to9qdSArQlvT2gEocn2kT0sSCwUcDXVX4YlLZ
	 8SbeT/7ZWSGjCGJgGbsQ9YagGzfQv3L3ddoZFfJ11cHIw4dJNpDdIcv3XfJ1XtpJV0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oqZUni4G;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D37C606A333
	for <linux-btrfs@vger.kernel.org>; Tue, 22 Dec 2026 21:44:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D37C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oqZUni4G
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so9704785e9.1
        for <linux-btrfs@vger.kernel.org>; Tue, 22 Dec 2026 13:44:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797975845; x=1798580645; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Icv5TanGXLch2bojA5ynkQbbLuSfPoOdEEZgZqUuVSI=;
        b=oqZUni4GlbznxDhCg/1Yyf/qLHE+OVoMrapwpGnecaPWCvUlOrkGNf0WTxguaWownk
         SmZBYW1Da7A5CoAotP/+y1oswJo31l9+kbsyn54ZJh/5fSwgKTPlfTl7cFsPLQFeK0NA
         nZNnFEj4MhRJQGLNLJB2o7Lc8zVFcuQ7zGwDLHy2zHDyPKmOT3O8oIIFsUsitjtsKW45
         RphYmilUnsODVxEarymMn5McRo4p15Y6Bw79DZrN6R5WaehCRwnpzjsVvb/aCBj5gOqM
         MphzE//DvOp3cZcwTGEav73WiAMrBbNIcbzbSouNMhbeVZfnNphmsd/81Pt10JG47JYJ
         cqeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797975845; x=1798580645;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Icv5TanGXLch2bojA5ynkQbbLuSfPoOdEEZgZqUuVSI=;
        b=sJim3Ie9IRWC9wON/UR1LskPoyQPi160Ld2w2z8VrQUg7AK6eGa6gft2ngwuSnUXhw
         dQ5ZoUmMv6dE5MzTkKA6kI8kOzId30KHknWRAQxck+iam2F0LaIDJ/p30YKE/Q/+ufe2
         2PMBQ3KxpwGFtdr+eQ/Am4pecwv6tP70SIF0hsaGo67pqsbV7VFWTpyjwMyShCvdlmkP
         WmlcBhF0gdtzoWWP0LO54CugvDh8fGzV1tzbqc3puzBd9mZS8DQ3kIJyb7wx/SNkbfoM
         B73d1EWrXWT9o/csYXzw/Zpke5SnhSsjPBUkECWjgSs+vzut9RLyWezHoxZJ1u+X+xM2
         OwMw==
X-Forwarded-Encrypted: i=1; AL+hErH+Bd02ZM8OJaSEssnFCOWeu5f8sqm0u397fKylxfGH53Lv9M/I2uE4ENmD0HQDJDwpGoPZIw1GO7DZSA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGgmciH8v9PEH5IQbT7aIj5oNcvaeMWoT6jqrAlbSqZ8x5FI97q
	WmUeMllL0J0m6f9VbXdT/k042hNGkpWHxT6h2VG/P38hPob2gP33pXby
X-Gm-Gg: AZFdTZcCPoID5C+2wA4M0gCL1+72CqkFFC3+ezafhcNUOJBzerPhkA9lRN5zFpnYbeF
	tBiVbQK4cQkPhk4wfg0hqFz3ZnI2YOM7Fp8Ye6rnoxkz/IuwRYQ2rYJN0xcKVBL1FSYkUpt99qs
	6PQqKIcHY+IbiYWlcgZsqsJASxT6UJCYBJcMjZLN0dAUocjSsN0pTSt4gBIC47WZO0jScYfZ+Yb
	xbHhrzpyFUmxP0oirJHGE40RbM/aqamE1xHUvtTwEIX3q+r63pH/4l0MXe9Ks82Fw/B1uN5JUAE
	QqGsi1ZixTjLOs2lPkpc5QGKh+0BrqCZ2/SFMgpAlC2PqCPAODw4Zb4viY8UKqb15Cl5zm0Ne0a
	R9SVlJVBuW0hriU67N7e2RqxVSDNLuI1OT1IPs5xqqZRR2rqKEUVsoAjAvYJYtlo0OYUytYdZk2
	Iy7WcwJ23EOi+Axm7zAqJAjATx6wwLXtGD95YAtTtKYjavKSpfMpGU8UhsmErWXNLfubank+WGt
	vUgTQO9bJpXOJGvMTpxvZVCJ2qxls+9XS9ZGqLiYE/fLT0CCntM1rdRml7Y+w3QqVZWSwD++QTj
	BbrCVAREgpQLP7A0PywBehNIYJiSZh/e04xcUpJ4Q1QC/IobxSMhBtmhQS5KR7eGP2pmnuZTiSF
	vQL4tl2UIQqt0V6sEBOKqzI3pIz71wvGksZj2ytQMhiVSueG5hoSh19xW04CjsQ==
X-Received: by 2002:a05:600c:3b01:b0:4bd:b82a:3f3f with SMTP id 5b1f17b1804b1-4bdcf85be4bmr63329425e9.3.1797975844522;
        Tue, 22 Dec 2026 13:44:04 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db3d:8a00:7e0d:6f9:5d52:b09c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4edd25sm317773825e9.11.2026.12.22.13.44.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:44:04 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: Qu Wenruo <quwenruo.btrfs@gmx.com>
Cc: Qu Wenruo <wqu@suse.com>,
	linux-btrfs@vger.kernel.org
Subject: Re: [PATCH] btrfs: raid56: rebuild reads from a missing device in one go
Date: Tue, 22 Dec 2026 22:44:03 +0100
Message-ID: <20261222214403.1589755-1-caberliner@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <df0e0f84-ae11-41a5-92c5-a913b3bf2afb@gmx.com>
References: <df0e0f84-ae11-41a5-92c5-a913b3bf2afb@gmx.com>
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

you are right, the failed read itself costs nothing. The extra reads
come from the repair after it.

btrfs_check_read_bio() calls repair_one_sector() for each 4K block, and
each of these repair bios ends up in recover_rbio(), which reads the
whole full stripe again.

For 64K on the missing device of a 3-device raid5:

  before: 16 rebuilds * 128K = 2M
  after:   1 rebuild  * 128K = 128K

For 400M of files, 1/3 of it on the missing device:

  before: 267M + 133M * 32 = 4533M (measured 4534M)
  after:  267M + 133M *  2 =  533M (measured  534M)

About scrub: this is for normal file reads, and as far as I can see they
do not go through the scrub code. Or did you mean something else?

The Sashiko findings are valid and I will address them in v2. I have not
run fstests yet, I will do that before sending v2. The tag will be
removed.

Thanks,
Christoph
