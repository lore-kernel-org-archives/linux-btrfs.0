Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796506986;
	b=A5WNKsT6JM/LEroLWEZZhtzaIy22SccKLjd+ARui6BIrZR4P5dKZb30A0SO+tMpZJs2L
	 LzOfLsLL6fRsTjVxbLFTTE6JSzWYDP+UugP1K63K/gzugNnBOeKbEOqLprOWwHMPWr42B
	 e7PaxvhCUvxDt2ymfRk4EK+WHLUmtPNhyritRldxgRtl9wZ3el5SHlj+GjStlWXDwSAHD
	 HalAzowtKietctG4L+fpmkp7Tz98q+xisrzBUadyob3s7ruzjOsqpvZysZHRmi2L5NmPH
	 ib+siRh886kAztNhgWeBmcZVaJ4qKHw9xSt1uyRCAZDaZtz3okJY8iAKuujf0qevTDQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796506986;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zsPS40NuOWRIP2FAhsMaA7fd5OrvGOiKIw95K9rzESE=;
	b=UIDzkhqHHb5giYWsUhtrgehYq3hMjTLs3JyVU948QaVDPhRbgzz9bZP24mOjk4BH9IEF
	 Hc0/ZpmqfNZKmDdiE+3rJ5QymhE9lOddMpN4ugOgpV2Z7Xk9NU+bvU7LEq6FO7asYqv5Y
	 Uv0bIgSzrsELJxN2BP5u3gL+QLfWDt4DbKLEG9GyTrKTipw6NmdUjHkMO0vviJ23lWjph
	 5VSP1uA+9JG+5w+llnG6rXs2i5lAfi8l3Sg82m8qBGYYGeQuFBnqGJA4raMxysdN4k172
	 +GFdrvJMQpHM7SCjTcoTaTrEXnYxKhUJg8l+4j6ncPiaHdr7PKjzZh3v8luq7dvdAuQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RhxyS431;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8507E606A333
	for <linux-btrfs@vger.kernel.org>; Sat,  5 Dec 2026 21:43:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8507E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RhxyS431
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6bc48670259so2341187a12.0
        for <linux-btrfs@vger.kernel.org>; Sat, 05 Dec 2026 13:43:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796506984; cv=none;
        d=google.com; s=arc-20260327;
        b=LcrEf610P0wyJoGlAYkqB+v4Zgl+KIVK/dRVMRcjEgSBcdcqhgIWhrps+k7XbSKB3L
         ZE22ciJDTXm79RkC2NafTmU6GhRry8nZ75/1c6FAX0x0EH4RhHZ3xkbmGIIlym7diKmI
         vBKCtASAS0G2eAqdklwB8mm6TmjkrOsfgNOfcIbltCsd3170J5tc3b1H8+zEuqgaGKxW
         oxSJd7LM/d6NGOyCCJYRFZ+dD+wDLPYtVN/P8DcrbEJ5Nklx7kB8fq9kp6ke3JCJMplx
         9eJK3xxKrvgL+Wkqzyu3Gmp3Nfzq9uTZjbfYZL5D/gai8iIIN81sZuPL9Lg9q8VlYl6M
         FATw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zsPS40NuOWRIP2FAhsMaA7fd5OrvGOiKIw95K9rzESE=;
        fh=x8PLxZh2vJhnmdf33s/yYsapxSaITpNXLGHr8Bq3jMk=;
        b=Wqf98llQVk64wA4R7m3QBk5g9v2B/x0YMjxv8JKGhI399a2qLkY6sxbYw4xFFUoKAN
         Xl2je7KSwyZH6bjS9//4rmEgLB8PMeV0i0aWuJ+YpoEDmhye3ZoGkK6S1JvWmoZ/vBai
         fmrQe+JiCH8UjE9fi0nzkBH5g6PNxGBoYnD/4V7o985Faxe7HOH2AEl5aZLIOwr9dmoK
         SJ9NMyXOUk6TeU8+YKO/6GYPvLSWA85e0e+2A5m0EODEEyavtWEbG4qdBoi/fTFU377A
         8Hthdl/9UtvBvttK93r6k0cMGPrWDiei9JOHP1ZPmf/LbroxxtECnj+iPM27qKNNa06w
         X5yw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796506984; x=1797111784; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zsPS40NuOWRIP2FAhsMaA7fd5OrvGOiKIw95K9rzESE=;
        b=RhxyS431yrkt/VPjJ5sgrWdnOMziZQ9+4gF0qNzQ4oS74QVOc/p9t26Ub8ggoKC8Jj
         ihubZZS8B5r1ZINrKzAU2mT0623o/XF9xqsFxDVrm8mDz62rNJYgIvRb4/gl0o1JJXrB
         3hNI7dO/ByPAxJJPv8+agt2GnBl4tQ99wyMl7kwbw+ZAUkmLQDhPokKqBfiELR3khz9x
         cRney5jSgesMAfWdjgFu90x6okJWYTfIpr3Eh+iSXwoDZYV00aaGA712zQ9t8PXgomhM
         swIS5MxcB57CHD9MmGBnEQFYomvQSzyT9PZ2dpHAQ9yfpFJOT9jVQIRb/7azyWjvZ4ZJ
         /yRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796506984; x=1797111784;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zsPS40NuOWRIP2FAhsMaA7fd5OrvGOiKIw95K9rzESE=;
        b=eNgkaAsXG7LLWnLrPo9JBQTFY90KujitTnR1SVl0m69I+N80jcKcVnK6eNzXzlCIUz
         NXO5QSN4wHVIuQUTiEsgvhfAfptURUDxT4iBi81zrbBgkupWsRTzL8fkCiHv7lBF6nag
         4zly4Zhk0J2Dv1Nxo3Sdv42kQ7E4iGK0JxUPYH21LRNbjvywUXJQ0zVjcd5V8LisqFo8
         4UL0zxCKuHfKg8P6sETTw7vv1tWZHBTj40uKbcDPGQF9Spq3r1E0TkIuxHgnUANZtrVu
         wXERE2bqGvR+BdzOEP3dK9+FmdiYp5kU38+OcHF/ROl7UTLEZOphrqTvI/ZMP6yzMh/p
         IKnA==
X-Forwarded-Encrypted: i=1; AL+hErFHHW68cF1mpargkOblw0ZBd1sGQ8GtlmmbxkWNPrDj3L/h2yg3gXK6lwKBXbApicjYIcmw0XQaUVggcQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uG7fJCY2fufp7/78K9GpWl+UyT2oaRUqBG9ZxeUhkL9nEVXs1AU
	GcsH8FFcKMUBX71gqQLJOt02OWjhjMmfBMB2wd0Yw6+gJFqp5G7kExXnkITDgvcJnt+kp0lsiLF
	1nIDXCOxMsO0thJBxmtLVnixD54fXiiI=
X-Gm-Gg: AZFdTZeTyeGS2q52TRCUj6D5m8f7+jnyQk6IiNajkgh5M3cQEG7QHB0xHgy7181JbMG
	4UOcs4Yu8gJwEmPF6HxPLe38Q3ldWlIEX06Xzx4+Z5mcpoVklx40/oHuiLZaTOpE8CR300ElAN9
	qA4cXVEvaLhJvT6KahL2ZhHt9v1wlAx4tfYk0maBqUyavDcbudLwsOGKFtSe8LrqCZrahx6hXBk
	R2QhnX50r6XJMo/G+2k/V85o7xx3xCc+/N6pnPQQ/iUk4MOIceU5qzHrIMYg8c6ZuKqBTzN/0vf
	RnvZkWlHoJl5LMBnzwSKFzTTFguWjiwGLIsi3YvVTy0Yo67Vv+XceYKK6lcmmHp2s+fvfOgHRcf
	KGZl/vVI4K6Mu0isScz5/8JU3rrkY/RePO4mKooAusT6BRaGJwUyLTLK4Zo2kGsRoOZc6zA==
X-Received: by 2002:a05:6402:4517:b0:6bb:64cc:b96e with SMTP id
 4fb4d7f45d1cf-6bcc1d0acf6mr3938335a12.7.1796506983647; Sat, 05 Dec 2026
 13:43:03 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-9-koray.fra@gmail.com>
In-Reply-To: <20261205142411.164484-9-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 5 Dec 2026 22:42:51 +0100
X-Gm-Features: Aa3M54r9SCAbIN57tojYKCUZjFcHZbMDDA--p68PAs-JgJYlOcZUxSHBJ103-JU
Message-ID: <CAOQ4uxjAnmyUak_MqGdRP1yGM29exm6UaK25vBRfXfTXerNVaQ@mail.gmail.com>
Subject: Re: [PATCH v5 08/12] fs,overlayfs: add fileattr masks support on get
To: koraynilay <koray.fra@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
	Jonathan Corbet <corbet@lwn.net>, Eric Biggers <ebiggers@kernel.org>, 
	"Theodore Y . Ts'o" <tytso@mit.edu>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
	Alexander Aring <alex.aring@gmail.com>, "Darrick J . Wong" <djwong@kernel.org>, 
	Andrey Albershteyn <aalbersh@kernel.org>, Miklos Szeredi <miklos@szeredi.hu>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Lauri Gates <lauri.gates@gmail.com>, Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, 
	linux-btrfs@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	ntfs@lists.linux.dev, linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 3:25=E2=80=AFPM koraynilay <koray.fra@gmail.com> wro=
te:
>
> Add transitional get_only_masks selector in file_kattr for filesystems
> that want to advertise their read-only mask on GET but don't want to
> receive masked requests on SET.
>
> Use it in ovl_fileattr_get() to ask the VFS for unmasked SET if the
> underlying filesystem returns masks on GET, otherwise ovl_set_protattr()
> treats fa->flags as the full set of flags and clears IMMUTABLE/APPEND.
>
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
>
> Amir, is this commit message correct?
> This is what I understood, but I'm not 100% sure.
>
> I wanted to mention the actual bugs fixed, but since I haven't
> understood them that much I didn't want to just leave the robot's
> explanation in the commit message :D
>

It's ok that you framed it as an API patch which ovl uses, but in fact
there are no other users in-tree at the moment, only a future one,
so we can frame this the other way around, as a property added to
solve an ovl problem:

ovl: do not accept masked fileattr set requests

ovl_fileattr_get() reports the real inode's masks as its own.
When the upper filesystem supports masks, the VFS would send
overlayfs masked set requests, where fa->flags only contains the
flags selected by fsx_xflags_rw_mask.

ovl_set_protattr() treats fa->flags as the full set of flags,
so for example chattr +d on an append-only file would clear the
append-only flag. The VFS CAP_LINUX_IMMUTABLE check does
not catch this because the request does not select APPEND.

Add a transitional get_only_masks selector, and set it in
ovl_fileattr_get(), so the VFS converts masked set requests to
unmasked set requests before calling ovl_fileattr_set().

Reviewed-by: Amir Goldstein <amir73il@gmail.com>

Thanks,
Amir.
