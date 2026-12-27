Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798389454;
	b=WtE2gpo3uIlVtumNeqOxLap+GFjEvbdjUtGDCoiQaZ0x4Dwc/Z2HHkx6lQ7/xTNqU9Pd
	 oGrQU/kjnIb4DWKOQF1IXVo/PPnKIiEH0ksenYxNdDphVLA+j66i2Yb2vO4LSBSYAevZA
	 mVLPx/uHhkTT+aVJxbWILMQjtMIG4mhktpVd2yBUauKdqKhWhjsCfZmeKFMRlGeSzb0+6
	 gd02kY2qUvdwj4VjOZQu1YygKE0AvdcdO7p6U1sXI4ZtKPP8CTN0i0Pum9mzM2dcdtY2T
	 TP+ehNMMNv9nsCaRqryahs4B2+AbZu6Dd5NaYgUPzlziSqOTm55RvpZbiT5cgfKusaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798389454;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:In-Reply-To:References:
	 MIME-Version:Content-Type;
	bh=qyByTtBkof8VS1pQ1zv+qkecPjFjseEbkc0z5gdlIbg=;
	b=I5UnzZIfIPF9/15azfcaA/Bz7V7pVs6abH8GsRUAdOcmrPDw4zdykCUaAGlwl7TTOZ5E
	 4CobkpwrGSUexvETE3YqJy/WY8E+mdL5iTjz/gp0HcVtPU4CuDHm9TH/9tLjBJM2ny/aR
	 iYxZ9Dmk2gdzWTvJLoTITUsw70idGs/+MjHMibEag0b9qdLOspLmnExKf0WO+rSMEZTYj
	 4SKIx0gZQuBvazpq3oAUe4HRCsRLNVyazepriFIS9cWlM6GQxoMg9I4U2O3aosNWjDQ8b
	 kS0072LAkE/qkoQkAMVlf30yiiK3kTfpDYf9NmfjV6kcn0Hnq44/FkSmzZBAEyXF3HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XDNGOCp8;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DA88606A31A
	for <linux-btrfs@vger.kernel.org>; Sun, 27 Dec 2026 16:37:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DA88606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XDNGOCp8
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1d46385cc95so1536073c88.0
        for <linux-btrfs@vger.kernel.org>; Sun, 27 Dec 2026 08:37:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798389453; x=1798994253; darn=vger.kernel.org;
        h=content-type:mime-version:references:in-reply-to:cc:to:subject:from
         :message-id:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qyByTtBkof8VS1pQ1zv+qkecPjFjseEbkc0z5gdlIbg=;
        b=XDNGOCp8l/7byCNbK7ON7+kY1Gjm7AVIe9uh0bJt+aqtEqH9sJNwxCM9XX4596cGAA
         WSB0t7JeCY+WGISKX58rXcQ3oTMdUUEJZFqYo1icPeBgGVlkvfdQHMb07YrQImNpQE2h
         TxrjmgCwWf08G+Zi/LvvZr1afpYVSTrTsFI3UYxKAauIasajfGl/znis+a3Kfu61CbI2
         YZaR92dEXpgXWEuZ5WQeUo3HrGBysNPc2/RCjgQ0bculbDyacEfQUxVDqJxfyQrcvihB
         2oQ3vLq4IsieGwX4RbRgRZcQszGaLDLPkp+oIRkxs0kSzVXpP1bwMCtGkNMSvOG3iWLS
         K+Tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798389453; x=1798994253;
        h=content-type:mime-version:references:in-reply-to:cc:to:subject:from
         :message-id:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qyByTtBkof8VS1pQ1zv+qkecPjFjseEbkc0z5gdlIbg=;
        b=CUOHQQdkfjoJVapl+cUuGhVvV8TZ+oNqGLZChWGChc1OpsnF0M2oPVZb9UFADiWgVK
         f4t+D9t1L6bVJZg4TelCG8aBjQNUHzHEPfA+Vul7nFNk01JCixv7iguB5RfFOEqleg4q
         nfv1YMZGSyHZ5i4wgvYUQAB+aDVJbloMa8UMpGQBP/gtmm1Sof/bQRr2ek12/0WtDW6B
         V8BAeMF78ODyaiUoigIqQmSj/p0HjtXUIlV0+y7g0KsOV63YB24Ll4RuinD1u8PnZage
         sETqaeLjuFgxGJikVBNS73RcEVW6XBTReIDbHVmgFAoe5gO0UKb6SOAGe/NAdO8UbTu/
         TL4Q==
X-Forwarded-Encrypted: i=1; AL+hErGPdGAQN+NE0JBygyjo9SuYoAh5f+hMOOlrKHJZxyCpUDgZVV+E7chF8U9f0Vg3MqANSagHs2RZNR9Vkg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEpNo5DxVuo0Uow7SFmM0+iByC9aCxAtBRy4m5zIyezvYJO5jUo
	bGclvcFFCS43bFCHHdFRxL/3ZDsSjBRmJg4a+M0z7u1Woj7f1/aygsT7iW0O5pMA
X-Gm-Gg: AZFdTZfd9R0vItAcEQGJYDka7Zpr1wTcsrOUK5aPy5BpNdUoelHuo+n47+3nuJGivW2
	bqc8h0mOrXAFETTnFUckRDHqdvk/iw177OEvgDyEqg1A8FZ/u2/qaSfkBP3oJ8GQAVInUffyn8c
	jlSZJ4pAD4XxZ+gTa8iPiWDdlQz3e4OHBSpGYfN7CK6gvnmZIq3arjpsAxE7GrwnjYagQfBLm6K
	y6CCt3tq6RAwHvP23Izlk/c/7IhpFu33n9GcLZFa20LHB//wLihWalPxR0f6vKzMVRo4Zf2SLOA
	h84ZRoYwYy3F3GdaGtnWbKtvIokkIfDd537xCkRqCMubNxya7/WSO3DJ8Nuf/2uCP48Re+3oCiA
	4ZrdBlylM0q/+N3j5tpjyG7Me61NVzBu2Xqu9Acwlkmd8fBnvf1q084gxlftkzB4ufNu7sd0CU3
	3X8NLyPl4DV/37NGutjCiCsDFxnEFnB5PBWwS9uOsGaJFUxDxyDlb1mWZ8vittl+f96HuP6y6rt
	229sqZvkv2DvsHMTCxLovMkPNGVEtT6A4wFlsJQWxKNuJdBZb0HeyPlD22Kjo1Malj3/EPNLDgB
	tTxzuwJdoJ0PSvD+v4LiwXRjBjlNJ1FVjybpkCb83zTgzbQYNM5Sbcwvl/s=
X-Received: by 2002:a05:701a:cc4b:10b0:1b5:1a6c:af64 with SMTP id a92af1059eb24-1c9b8186185mr17281151c88.17.1798389453178;
        Sun, 27 Dec 2026 08:37:33 -0800 (PST)
Received: from localhost ([154.192.225.20])
        by smtp.gmail.com with UTF8SMTPSA id a92af1059eb24-1c15eb45204sm76222639c88.6.2026.12.27.08.37.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 08:37:32 -0800 (PST)
Date: Sun, 27 Dec 2026 21:37:26 +0500
Message-ID: <2e51d9fdd26cd41ba697201b2f5d6540@gmail.com>
From: Umer Saleem <umer.saleem.lke@gmail.com>
Subject: Re: [PATCH] btrfs: fix qgroup reserved space underflow race
To: Qu Wenruo <wqu@suse.com>, linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>,
	Yifan Deng <cucdylandeng@gmail.com>
In-Reply-To: <36b84fad-a123-4394-b018-7e91d018c7f1@suse.com>
References: <20261225103929.364881-1-umer.saleem.lke@gmail.com>
	<08eb7dc2-8ab8-4451-8c4a-3903862488c6@gmx.com>
	<2f58ddd48e8639da419b8d7807905d0f@gmail.com>
	<36b84fad-a123-4394-b018-7e91d018c7f1@suse.com>
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8

Hi Qu,

Thanks for the idea. I went through both readings of the changeset
direction.

Reserving on the 0->1 transition inside add_extent_changeset() is the
tree->lock hook from my last mail, with the same blockers: an -EDQUOT
mid-range needs rollback across set_extent_bit() dropping tree->lock,
and the evict path clears EXTENT_QGROUP_RESERVED via
EXTENT_CLEAR_ALL_BITS with a NULL changeset.

The other reading is to pre-charge the whole range, let the changeset
tell us which bytes actually transitioned, and refund
len - changeset.bytes_changed. I prototyped it: it gives "only the
winner gets the range" without a lock and closes the underflow race,
but the pre-charge counts already-reserved bytes. qgroup_check_limits()
sees the full range before the refund, so a partial-overlap write at a
qgroup limit returns -EDQUOT where the baseline only charges the
missing bytes and succeeds. The all-reserved fast path only avoids
this for full overwrites.

So I kept the per-inode mutex rather than take the full extent-io-tree
change and sent a smaller v2: count the missing bytes first, reserve
them, then set the bits so -EDQUOT returns before any bit changes;
clear and release each recorded range under its own lock hold; lock the
disabled-mode clear; and propagate nowait so reservations use trylock,
return -EDQUOT without try_flush_qgroup(), and skip the qgroup free on
DIO NOCOW/PREALLOC paths that did not reserve space (including split
ordered extents).

The commit message documents what remains: the mutex still serializes
same-inode reserve/free and spans the pre-scan/bit update; GFP_NOFS
allocations can still happen under it; buffered NOWAIT teardown still
uses mutex_lock() and NOWAIT allocations can still sleep; the
pre-existing unlocked clear, copy_one_range() window, quota mode races
and unlocked destroy leak check remain.

I tested the race reproducer (clean), and the qgroup limit test
(partial overlap now adds only the missing 4096 bytes and succeeds).

  [PATCH v2] btrfs: fix qgroup reserved space underflow race
  <20261227161843.23146-1-umer.saleem.lke@gmail.com>

Thanks,
Umer
