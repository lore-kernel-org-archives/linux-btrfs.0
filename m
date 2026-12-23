Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798059328;
	b=r37K8VW/rMXidqqcZgmW5RofUrn1ZXGt4KQcrQ1uuynaJ7GUI2JxIjM9gQWFs2yu8upp
	 4ka8e3fpTj33DTTQn6iVadBy25n1ghWdKduGvaQaowjFnoIfp2KTvg5lm9Mvjh7WCjgWV
	 JXQ1nT92ek6x6NPGwfCIN23vOAcctdyUJHpvlWuX8j0mIzzRBqopRq+rHlythGe7NI9hN
	 SrutbY7ST9kUxWIMIAVtmqkwV89gyZvnR351uzUygSHtTQQ4nxzDm5lopmfxwMcdPYpih
	 rbX42xbaDovKG4fDJXKdFL4SpqtO1HjWQn34dUQsXJ+b4brM1CF7gjVigZcLemWKPAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798059328;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=+6y9aX7f8VMiiSn0GeLqwVu7tvTppHvMZstkOrZam8g=;
	b=VIUASNtwOXXV9JjUwKYkAQ5ub1JtkzeuMKI1GY/4JZKraTzr0XD+RWJtLyBK+K+JoKdQ
	 lUrOls0aQdnqa379lomTnLFIHt+oCSS5gDdaLY0wEtiA944+jE1s1ggUwvTm8w/k1bXEF
	 lNrxNPJZabJ5lRCdxELo9rInjggFdj+qJGl3S/JLu3hiBgWbZ5prfNZB4MqcKYr+D/+QZ
	 5KnKJhuKR/CaiCgEFho89u1hAa6S7sYRRlhSaRXw8s9ZlQOW/mardyymIZ2cbcC1QYaGm
	 d+IofookgafZUMYL/Yv0c2SfiB4iP0UuN8/uep3bl/YkrpggywU1JTEi/xi2Y7xTXJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="F/5i7AZx";
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7884606A31A
	for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 20:55:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7884606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F/5i7AZx
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so17915865e9.1
        for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 12:55:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798059326; x=1798664126; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+6y9aX7f8VMiiSn0GeLqwVu7tvTppHvMZstkOrZam8g=;
        b=F/5i7AZxmFdq53iCNFgI7JEojsv4xkKJ1DH5Dunm0bgGa6zrRb/9pGu77WXtqFc3QD
         vUW7Jx/LitmOPwyD47SVCQ4Iwllrv05TxHf8my3WCSvfvBaYbw0vPZQq5//o0+jv9qoj
         6eW4K2g50VobGT61brB5zECbAIAD1J9DPRxZRsTGj09Iy5GrCwghiDItTviDqtptdErm
         ioiokfafy8vn/3abh/7DSGeFKVHXU0d5KztGjhezwF9aVKQA1pdymsaSPF1p9E8UIz72
         1BqCGNv+3KV1efp3FJJSCn0eAz1fmc9ldYZN+vBS+qAoSJHJgjf1ciXJn3+jU3DT2udq
         WTzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798059326; x=1798664126;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+6y9aX7f8VMiiSn0GeLqwVu7tvTppHvMZstkOrZam8g=;
        b=s93NovMcHLc3ekNTy6GsdYG079M/fM34K7837LaKaZxTdhDZFVB68Z01O11zULN7fv
         Ozucg49zdDaEyRHdrONQjany28BtsCtxNYFt0btQtNdBJ+0CF56R9uBzi2SPofytP+Ep
         r+rmp/chRjT2/aw8Y5/ZT11KnxRvMvvoKahxQ/QsKOYZMsZslaLuTStB7b78NPvYORGI
         yHsXvnSGF4B+EEWNeJcKjYsIo9Y9oVrS3ZirQXNRVVRDvt+ws8fURbhRpq6U6i4UwOC5
         RUAny+DXu6JJGPuvccz7jQtZTOMg1Xi/0WsWq3FrDmSJeL8x9wZtdWnfYYVxnKdKwcXw
         BsgA==
X-Gm-Message-State: AB4q+uF5iZDKzVRw9U8PFo8DQIC5Yo1KRAxJWOOEQpn49jLzukpTrPjd
	4JiXQF53c4uEEAlnCbxcqFYqPmskzr1N0MVqiYjdrJa1iOKSgVK27PKh
X-Gm-Gg: AZFdTZd3Gltsuyo1aCqmsjFWR+S+6OJlGPdKj7n+xRmwjittRgHhVwE8+07aohAa/dU
	ZAA3lz/60OHyMpax+GGcAmVvgj+Nthj3K7bxlFoTqqd1BxReZY6sGr63RZ5WRgwH/dVCYIO0o0C
	p5zbyP5kGTgcUg990vxBoJbR1zgjZE0N/zqf/qBfevraFA3VhIWcDAX6RfAYBrM4OdlML/aS8UL
	uuL9H14bg0VjoNeyqhDqJF4EcY+1G/nbX4hsDom/HAEoKmkCP4eEdo+z+YgbwJTLcYRV+uAtAIh
	BciLljGzbTxMtrVP2QQBetszojnvnHA+MSTTd5ggDGauBjBjTBxGnRWpiuvxSWbNJgYrWgWhuWA
	icnfxr+tEB7TAz9snwZ4s1hKdzUf2p3pQrYaC/C4SNh2Den7QVGSroZbQztzMQRyTSf6VmTLbhb
	GTvfGWg0Xt7+J+FHhY33xiw5/cu05ssPfYVvQGN3UaRJ4dG1et9yqXFDBNWpdbmMApFzb3PzLz2
	9kAkQgQLNjbG8FAxHDAbF4WGBVn0k3f9YVU5LhDfy27h0Ls0WdRrSCy5dO8lGUSQvUDB/PcBfc5
	Ju8RYY1RnfBj6WvhEUkCbAWPaCK6RuOMbF9L7HpWNHT9/BGl1aCsqZdIcI3gGznJmPsAE0AC4wQ
	Yn/QZU2cSMb7W89M7xJeQkuOv6AX2S+Xx+dKbdch6AA==
X-Received: by 2002:a05:600c:34c6:b0:4bb:e992:1ddc with SMTP id 5b1f17b1804b1-4bdcf8e36d6mr115955845e9.31.1798059326185;
        Wed, 23 Dec 2026 12:55:26 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db0c:3a00:19ea:adf5:4104:6806])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc3a3fc58sm212830935e9.13.2026.12.23.12.55.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 12:55:25 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: Qu Wenruo <wqu@suse.com>
Cc: linux-btrfs@vger.kernel.org,
	David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>
Subject: Re: [PATCH v2 3/3] btrfs: raid56: rebuild reads from a missing device in one go
Date: Wed, 23 Dec 2026 21:55:24 +0100
Message-ID: <20261223205524.1634193-1-caberliner@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <24e8761c-83e6-4f28-bf06-795b6685508f@suse.com>
References: <24e8761c-83e6-4f28-bf06-795b6685508f@suse.com>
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

On Thu, 24 Dec 2026 07:19:44 +1030, Qu Wenruo wrote:
> Both results 128K reads. So does this really saves anything?
>
> IIRC, with the 2nd patch, we can just skip this one.
>
> Just as Sashiko pointed out, overriding the mirror num can screw up the
> read-repair retry, by trying the failed mirror again.

Thanks for the review of patch 2.

You are right, patch 3 does not save any data after patch 2. It saves
I/Os: 2 reads of 64K instead of 32 reads of 4K. On old hard disks this
makes a big difference (512M in large files, first of 3 devices missing,
raid5):

             patch 1+2   patch 1-3
  read            683M        683M
  I/Os           90206        7450
  time            408s         59s

With small files it is only 14s to 11s.

About the mirror number: yes, if the rebuild fails, mirror 2 is tried
again for each block that is still bad. This is on purpose. A single
unreadable sector can fail the rebuild of the whole range, and the retry
block by block still gets the good blocks. The cost is one more rebuild
for blocks which are really bad.

If you think it is worth it, I can add the numbers and this explanation
to the commit message. Otherwise patch 1 and 2 work without it.
