Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796335891;
	b=nmyz/BGH8U4lOmY20eEJ9t//g/jFyW7GuXHLEFSeMSUDK3ghUwLtHan392ShCL+mHoGq
	 HUmp+8UNdHTB+yHTPCQs2zPD7coeZeBqe+vWNtYQ3M8gbJIwWLPlbNp0SJJ5Kx2WdG2so
	 jF+qZqkqlxgqe/oAz7n5avbwizfa0by8cAJxFjL2veHvhRaRl8hXsjd9xHX4MSSn4qtql
	 0DDi7sxkmfr+9WyzbcdtmII5RnS4tN3+PB3lcKI+vZtkKEB5IBQfjbwdpzIbQcBbpJliA
	 /Ap8+2+VgscBR5CJX1w7YcREoLQsNn7wLgFNYYtS0pHhLMziWYFCUtlwWWvoMz0OBTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796335891;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=1NAvvNTwdbuOrfsTzh5m3NJ2ZXotTKUOdkBn74ckmNA=;
	b=uvbVK6l4CURbuzxmHPgEkDr0NGfxzki3jL5pe9y1heOAjuJPxiXn/f3KFOIIrtVInBqj
	 Okqc1jtLhb/Y8p3J6VfROD2sJGqgAygK1+uuRuonDebwh07vlitTHd8+O8yP7lg7d1xq/
	 B1P+WBA5lE/uldhWV0wnLUGeqo7ybsZC72IocX5R4z7366J01c1Klcc/pp9/898JUvMBR
	 CdA+PrMvY/XMCuYuItyC7v2zlj15GjLBR9UIohrf7eMXCYCfZmvjoBc4HFj4QQeT8bBIe
	 +itXLbaOW2h1m7mK+AX+2c1FgPqTY6W1bgbD9jH53SZp3/jUOBE25aEY3Oa1+qgK2og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raidlab.org;
	spf=pass smtp.mailfrom=raidlab.org;
	dkim=pass header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=VkSAtkMP;
	arc=none smtp.remote-ip=185.70.43.18
Received: from mail-4318.protonmail.ch (mail-4318.protonmail.ch [185.70.43.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7129A606A322
	for <linux-btrfs@vger.kernel.org>; Thu,  3 Dec 2026 22:11:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7129A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=raidlab.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raidlab.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=VkSAtkMP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1796335887; x=1796595087;
	bh=1NAvvNTwdbuOrfsTzh5m3NJ2ZXotTKUOdkBn74ckmNA=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=VkSAtkMPvGkSCrJ++iZvr4tV+zuS+P8C9XPF8aw8qUVR8gGU4UUsX+jDKEZ3o+PZ+
	 z44CztoLqB5zqolUuPPKEOL5YliUgwMN4MVnYGpg9oYpwaBfPgZ4NrtlLhNA0A2SRO
	 OF1urIjTtbxxLRaJGNe2NrNCfMiD/i/QYiXsTeNNZ1jw54y0uORwpSKRPlZW6HaPLe
	 ERHRlz97bK2lOrx7u63k/apXaQDZMF2D/kxTey11t2pmMX0FvhmPOlb2ofDc7ML1/Z
	 xQdXWn05AqbNy7EvxXOuA1b5aqpMS253nkDIQENNEe8l4JmSHmlwExX1el47Gv8C6D
	 iieGa4wKY/N/Q==
Date: Thu, 03 Dec 2026 22:11:24 +0000
To: Filipe Manana <fdmanana@kernel.org>
From: Miroslav Cimerman <mc@raidlab.org>
Cc: linux-btrfs@vger.kernel.org, David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>
Subject: Re: [PATCH] btrfs: fix fsync of an evicted file logged only as existing
Message-ID: <GWPERbcJYWBo1AyjlYlX5718ZVeBBtOtTLMDT5ur1KMymFUZL4oVyclACFpObc-s_mXLmJNNI7jZT9QAPYjJBD07hc4dtGrOYY34NTwqoI0=@raidlab.org>
In-Reply-To: <CAL3q7H7kZ1SjvE5p_5tOnKnjO76b+uYM7cLqbKiQKd+17gGm5Q@mail.gmail.com>
References: <20261203001743.401733-1-mc@raidlab.org> <CAL3q7H7kZ1SjvE5p_5tOnKnjO76b+uYM7cLqbKiQKd+17gGm5Q@mail.gmail.com>
Feedback-ID: 232820807:user:proton
X-Pm-Message-ID: 334ecc7b0cf06e7ddbf13cfcccaf64baf84b088d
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
Content-Transfer-Encoding: quoted-printable

Hi Filipe,

Filipe Manana <fdmanana@kernel.org> wrote:

> I wonder why you are tagging that commit.
> It did not change the logic of how inode->last_log_commit is
> initialized or updated, or the logic of btrfs_inode_in_log().

I used that Fixes commit because my tests spotted the size symptom
first, and 2f2ff0ee5e43 is the first commit where it gives size 0 for
my reproducer. I should have just taken the blamed commit and not look
at the size symptom. In the parent of 2f2ff0ee5e43, the size is kept but
the data is gone (I did not test this before).

Also, after your reply I looked at the history where this symptom shows,
and I found out that from 2be63d5ce929 until 64d6b281ba4d the bug was
hidden (the dir fsync fell back to a transaction commit).

> The right commit is: 46d8bc34248f ("Btrfs: fix a bug in checking
> whether a inode is already in log")
> Which is the one that adds inode->last_log_commit and initializes it
> to 0 and adds it to the logic in btrfs_inode_in_log().
>
> I fixed that in the patch before pushing it to for-next on github.
>
> I've also sent an fstests test case to prevent future regressions:
>
> https://lore.kernel.org/linux-btrfs/6b753eda6aa996301d0ed075f305f19274590=
46a.1796305225.git.fdmanana@suse.com/

Thank you.

Miroslav
