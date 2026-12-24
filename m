Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798122490;
	b=1EFJAMQyMM9Jld3VAaHNLLouWhgN7np1i/KH//CyoqaxhrOVkHzP5m6vKlOj9Tgc75Ca
	 pDDKsbLvEbEJpwIt83pXkPw2+yjTCqefW7aJXtf0GXQvrTOCFXeOzvMSXc706RkrEodUt
	 7bcZCylPx9rn5oeklYKZ9ZtyvM4DzJ4bi8h6y7hGl7ttnVMAFpftepwNJoeyGNy2Sev4k
	 kQ7riDqusn0j5XXQyetKikNWugSAYO1Def166TlFhUzDO7Hkgr7AF75k/m+HzzymyoJ0P
	 N0KBhFIkdc1FFYPZrm+FfQikF2ie77eLN6XTaqHzabtoI0XQeD7c/RqXpECNKEQF7wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798122490;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Vj9Z4bRvVq4uthstKvhLmGqCVCeY+9Vy2tIc5ULwTMk=;
	b=mT4Ovxthsri9dt8tFtyzMRhR3Gnzl8VyqWHOS3sbIurIRXyy+GTX9dE64C5C1MWGy6o8
	 d3ycbUoMk+Z5f61SJ8teRRAFkIIwQ1MfduGpdvF/nBKcergI7/ChKLdWa9CqNf01KX6Ns
	 fhp6L3yLAsHcGgh+EfP7SOGLMChvDCPtsviVir0hVhjEYOhjEChAGY5adm+wWacHX1Q+7
	 3+Lc4CBZMicXgICateH93RP5lZ9bCD6oydKT/YafrUSzzR5G9jN0l6hp7RyGVy4dd1sS8
	 Se0I1f7wqixZbJTtV28hqog7+V8JvMhB6YhlQsMOWR5aGxIGjyo978hyhyJqZK+Qr8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="XiIa3/IX";
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D079A606A31A
	for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 14:28:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D079A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XiIa3/IX
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4efee1d20d1so1474084f8f.2
        for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 06:28:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798122488; x=1798727288; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Vj9Z4bRvVq4uthstKvhLmGqCVCeY+9Vy2tIc5ULwTMk=;
        b=XiIa3/IXEDEwM45Z/Sv4dwM6ueGPjijq8msrbVKAXcjlOyYTeCSRwK+7aaWzb1WQ2a
         mxoHDBmSsZd9mezX5HNy6ifPZAHqjPwlGxSOm7g8QvWDUUNDO1N8/VMayKMu1Z+3aiDp
         xPzDHm5gzXWbQL9eEj9nI0Q2EsJ+9jbgREMMpSG57QfzC2Eajt5u3UgTODxLeMQXVG6l
         qLN1rYPOpFGl2LU1x/T0PSlvb73bfAaMB5LfdR1xKVavpVEhGvblu3JpvPVbCaWGDy+j
         +lrBvwY4jS/EHVyzwo1WBQ3KmUBc9+VMwxiZcgkbcu6Uh3e/B3tKMXWP1P3uoMFsDUIo
         OWIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798122488; x=1798727288;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Vj9Z4bRvVq4uthstKvhLmGqCVCeY+9Vy2tIc5ULwTMk=;
        b=kzReoKpeRdFpsHSKSup6bXqWwDOrZbYk4V/JVMPq44q5wqIkyXIijYbYRKhiGkQOxM
         HKzazPBirA/Q6TA6dyCfoJxIfKRgImouvsZ/sWgJPAVPXDUJzuqbDvLMtchl8DSR6X+i
         8QPE2mWa3lecYBnS7iExsMkW6R5HU+KcObThWGKVoaIoOniAGyMC8ZjHlehise42R2NW
         KqQUKcjvsggICakxh2MqrC4VbOA+cnwcqwHmZ4DyugvT2lZeVzBc1DXVX4s8btuHeRYG
         VJbgiRqg541eGhJcU3KwShPd9T/qdAkJBikTJSmaF9rWKyTBIl+TjMpJnHh+KrejIKiU
         u4IQ==
X-Forwarded-Encrypted: i=1; AL+hErGdq0HDTJu/dQSAObvtlrupoNmeKDwBKumIC/s+WnqM8ojxvg7PPfN5gjEXSAILlBiZ9aiyBebLpfwJiA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFRKsfsjGIfcPU2kzV7wYgTNyWjKYFNe9XdB9ZVuLVWraykSqKo
	ceOGBFHhng/ZB1OKp0LIHAjxzAnnheoOf8nwxc0lzxQEWm4v8S4AxQOz
X-Gm-Gg: AZFdTZdjMbIzmAnvS3xujL2j2vzx9ItZY+qVCuVrBnCrPEeZQhKQjqRkZXqCMEDjWev
	6MMqR1rlXBBA2+QYLp6hhsv0Lz1pKqpT3c4FUg2rvlc3ptbOjO1CDIenbdVezuGCiiTGdbQSMhV
	yxecVk78+hsJ2qJ9fckCjxC9FcdmET/i3kJnfVKKvo7YzdzlZKNVp1CL0nJWIz8BqPk4bkYQEwd
	GtyjiSstpD423GLLJ5vysS65w3MfluTl3O1h9HsEk9vK0jDMrJftpUFTMdcgw6tSgSTn5VmsyI4
	R1N4GFZJkmFjDwnE5kRnQF60CddGfP/RZKYlw6/Cx4p6QG4ZkefgOK0qnjxI3nNbGGxOw0zhzie
	Ez7GmwEVNIN2UMb9k7kSZ164Z1E3AobQPvfltEADGt2p8LKq8UPegJfOtsoUD5QZYMH7qAs87HS
	cnGwhgbc3WX7EcFU74GIaVrjMm1n4OUEPMQVuVC3W/ltXZbevdeZ0xLbWvs1u3FNR2vye4zN+dj
	XFX781T/xE9jMQo3j8t54FDm+uCKQWnMy7KqjUHu/ci9o/ovzsqp1fdLIoW2WY7tHMHsSYbrjnG
	vU5bEegZqNSIWTVN5w3lP2z8WaylI4gd8xvk/p238AsA6pk1azeLDXUYkhHjXSrLL2aC5mqLigT
	SCiUGznLLGaubJsczCV5vliN/nQWGpn6tqb5xLwkakvc=
X-Received: by 2002:a05:6000:41de:b0:4ec:2bfa:c4c6 with SMTP id ffacd0b85a97d-4effb79729emr18278896f8f.3.1798122487968;
        Thu, 24 Dec 2026 06:28:07 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db19:9600:ee97:63eb:5889:7703])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee238c2f9sm37747377f8f.57.2026.12.24.06.28.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 06:28:07 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: Zygo Blaxell <ce3g8jdj@umail.furryterror.org>
Cc: J <introspect10n@proton.me>,
	linux-btrfs@vger.kernel.org
Subject: Re: ENOSPC and unable to add a device to rectify
Date: Thu, 24 Dec 2026 15:28:06 +0100
Message-ID: <20261224142806.1323738-1-caberliner@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <axPTpBvTjVRtBXoP@hungrycats.org>
References: <axPTpBvTjVRtBXoP@hungrycats.org>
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
Content-Transfer-Encoding: 8bit

On Sat, 5 Dec 2026, Zygo Blaxell wrote:
> The lower risk option for a -stable fix, by far, is to revert
> 882af9f13e83.

I can reproduce this in a VM. After a mount with clear_cache,commit=1,
the metadata was damaged in 10 of 10 runs. With 882af9f13e83 reverted,
it did not happen in 10 runs.

I have an fstest for this and can send it if it helps.

Thanks,
Christoph
