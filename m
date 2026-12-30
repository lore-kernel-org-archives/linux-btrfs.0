Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798601940;
	b=Xl9AFrDZG1PJAj1L+BuDKkxFyWVy5GYbc8yBGaT8yhhpGbl8Qe8Q1PdsK9dwg56UIj9f
	 FTB0cJsreM3/M505OZqzNTghhl6mqPbyErI46MrZVm4ZVoiDYD6IjRai4R/0d7CzIKMrJ
	 NUje4HkJ54hLjQ5rctAHxMym+beLqToMjhgNRgrAiKgiv+lH0Rge0SVLGKTfruzoMa1td
	 HhmeYRllhpw/ZcVRQqqFCWP7uIRrTQVq7dW5dWdo4vVj+ohFf31xQ/ImejU7f+Ttm2zox
	 GtxCf0cVn+8/Jtv8WsxH3qNaKoEKeFG52gjxPXSffz5kUeQwtZ7iY+lzzIeAVMcccug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798601940;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mdA9WQmQjgcxcaszCYoTRVguv8Fx5iRZwZEOwoFezCM=;
	b=ntqk1cN+ZHT0UaE+vPfcuCMNGsr/zGEh114ybeUXqm+AJLUquUU3Gvv6mo78M8pJcPiT
	 ryzhbEmafgBG/7KQaSI2UEg3mGqwFbZmPdy0452DpjXX54zBJ0DmWrLYXtF1CtK8eLmuu
	 lpy8ggYPGevntC4SLmuDFQ0L/CLcWlaxadVofZBo9Z4SarD8X91ltFt5mvZbsI+FS20GC
	 JFfTwFXuumNFInODh8IX7VG8ncVOwB6qN+Uu9KRQxjOF6b4U9H6Ek/ahA7IVNiTgM/FTA
	 kvIHmb4UXGwTOAKTQ2kHJH5Cnf5EgNsdqlJGkBYWKWte3kU0oLIgtLrIjIbPta7xxKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VXzKjvZ9;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97465606A335
	for <linux-btrfs@vger.kernel.org>; Wed, 30 Dec 2026 03:38:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97465606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VXzKjvZ9
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-ce3f051738eso4021011a12.2
        for <linux-btrfs@vger.kernel.org>; Tue, 29 Dec 2026 19:38:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798601939; x=1799206739; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mdA9WQmQjgcxcaszCYoTRVguv8Fx5iRZwZEOwoFezCM=;
        b=VXzKjvZ9HzB3FubPkttm4Gok2ET6Zzx8bUYXV2nhkkTDIX7WHeITg3DUEp7FRDJTix
         QwZ95gbRlZp5FSob7L3g3pKeUI6puTxkIfhXO2IgHXbEQrgQcOSq/RHgFJcV4IhKKVdX
         HRce85cM8vMM16oCOmMxieglFuBV7kHPICYZKGqFhbFQo17kcZVuVtTTE/y6W33vrRFx
         zlDMzSE5cAYrWmW6sgJRDGnxBPWMSwxIUP5+ZOvVFJQZvY2zYdX2jmqmxUcvrmRswF6p
         hLJ83rZZs8Wzmsahb75t1rE01ab+Y3b9PW+36cUattKJtTkHqyZspC4mXFO6ZNq8Tqrn
         qOfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798601939; x=1799206739;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mdA9WQmQjgcxcaszCYoTRVguv8Fx5iRZwZEOwoFezCM=;
        b=b5UhK15q4/Fg5HoyvTZKKAENUViXBCYSc9w5xbnXody/0SRIlwPDBHDOpOezrIKM7+
         FlppwCLd2lZsx8IB1gbPy1bufzGLTwt/RpR3VkLqOBkA99lzie5aAjlrW7Np51IKrymx
         Msr4oD4FdgK6KqqOA5OxpJN8bCqBHlquuT08RzZHSnEORvMvxEPusndY+iAIRkptR6M8
         iZBxKpgqYENjcK/NA3Z+L8W/t28pgbvR+PykCDwmsE5EI8NJwB5H8Y6faWi1o754XqdA
         9xtW1PH6FVbKmd5ypYHrEr2bilmlt3TeqJqyNaT6g9BK450e/4WIdkUP8qdDXubl9gAq
         y0Yw==
X-Forwarded-Encrypted: i=1; AL+hErG4qr77TNQVAy8zzmzCM0BigHFv1h5boM3cr27nwb901T0AkhhEVulfnryt20liWee+4heFaQHk/gd6ig==@vger.kernel.org
X-Gm-Message-State: AB4q+uHYzknxgpYFqnWPY8FIpenwLzU5NxYlGzK0haZbYo5VsJuVRXj4
	Dygmui+5uQcbGVkgO2MRkTR3qAFkurmXDYWYX1X2zljS600uPJ4CYF2/
X-Gm-Gg: AZFdTZeunKFBcw8cld1Fsd7zXZEdGbN023xg9VFW/dVTTez736AsvLkkbksPbXZ/RES
	GWMe2m358GSLi5tuwS8vwi5127Rt0Qyf/POB1AbGlvKmRHjI7Lq2ntqCgyYDa45E+KlZSblt1KX
	wNjlIAMLzAmoUj1351MBB23j9/ug1dfJTdESzL0pOgfCWBQx6XUNZN79eumN5oMRzpDJLZxBI8a
	PiNSC9hXLZU5B4qxxQ2duCAUxpokGKwSV7/Q20U2I4SaYcww4ub1fdH1MQRRjwG4chd2SpTmcIM
	MByDFB7sC4Lsosao4Skv0cXe9HFpBjT6hKZAuuKRZNcUdw8XqE7vfI4+FefQtIxy+mlVWNXrRCE
	47bOjsybh575btyQCkKvvBpRpjW40VVnL+31g3ft+1V3NHagCnnMJpROWJGEfkqN8ORaXNzGNh7
	1rWlMJtX1IUmeBS7UFakZUaU1/ZFTnhzDf+HtmtHnWdzTMG+IMkknI42HumDktmaMUwT6dYn/ip
	saZaX+UdEWbxYkQetQ6IOhKL1FGlEX6wwCezCWOJgCbxP0++KLgNkJG6VaGGxIvxbMZ0fASLUpE
	i8p4JMMGmR27KRujPIQGu1l9sIvqY+Mi8hO/p+53ji+v69mHKWgGPLMrNnQSA3rh/VV8YJQGkrO
	fo8Os6QJpb+eYcB8+lvrksZg4OZOJcgEyrmE2HFdGpd2OCdrn+zI=
X-Received: by 2002:a17:90b:1fc8:b0:3b9:47e9:5b18 with SMTP id 98e67ed59e1d1-3bbbb7d8e28mr19370692a91.43.1798601938857;
        Tue, 29 Dec 2026 19:38:58 -0800 (PST)
Received: from localhost.localdomain ([71.18.96.12])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462529bbsm23443004b3a.23.2026.12.29.19.38.57
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 29 Dec 2026 19:38:58 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Qu Wenruo <wqu@suse.com>
Cc: David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>,
	Christian Brauner <brauner@kernel.org>,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	linux-btrfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yifan Feng <yifan.feng@bytedance.com>
Subject: Re: [PATCH] btrfs: accept a list of rescue options again
Date: Tue, 29 Dec 2026 19:38:55 -0800
Message-Id: <20261230033855.77291-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <c3b64e5a-4c46-457d-8451-82ba220e6cc8@suse.com>
References: <20261229215216.53298-1-evanfengff@gmail.com> <15dbb408-8304-4791-9a5c-5c323bc88b32@suse.com> <c3b64e5a-4c46-457d-8451-82ba220e6cc8@suse.com>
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

On Wed, Dec 30, 2026 at 10:21:15AM +1030, Qu Wenruo wrote:
> That's unnecessary, as changes to ctx is not reflected immediately.
> Only after a successful parse, btrfs_ctx_to_info() is going to reflect
> the changes.
>
> So that's why we are always directly modifying the ctx members, and no
> need to bother unknown options.

Thanks for the review.

For mount(8) you are right: it gives up at the first refused option
and the context is thrown away. The case I had in mind is a caller of
fsconfig() that goes on with the same context after an error:

  fsconfig(fd, FSCONFIG_SET_STRING, "rescue",
           "ignoredatacsums:nosuchthing", 0);    /* EINVAL */
  fsconfig(fd, FSCONFIG_CMD_CREATE, NULL, NULL, 0);
  fsmount(), move_mount()

An earlier version of the patch set the names directly in ctx, and
there this mounts with rescue=ignoredatacsums, half of the refused
list. With the two variables it mounts without a rescue option.

That is a caller ignoring an error, so I do not feel strongly about
it. If you prefer the direct form, I will send a v2 without the two
variables.

Thanks,
Yifan
