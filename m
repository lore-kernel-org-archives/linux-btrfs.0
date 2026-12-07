Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796651763;
	b=ebNYZ/28pktfV1EY53Xdw2xAxRFFWHrKdj7F0ibxf0ZmYUn74ldqYus9hdw6+bWUkFly
	 bGIRfVnCMTBrkI4I4jDFITL8uu60cHvF5rkachZaCS6o1M0wwi7h33HxYybOuL2PAUpga
	 aPt/7SO5wLBbVou/QsYysnuVyaUrJwv2Oy8iNZ5OBjh5V1OaQRuKXNno/ciaVdtvH2Xq6
	 vieNOpXEqfTyTt2FwMU8CTdtIcZfazC+S+bo8HfEj83Jggzz9t8wRaSIbwExAUY/8Lkq1
	 G9Htot24XHR/B+dLEKXE1YyIYhBe9/JF8IPqvM4HQ+t83NdC6pS3I5kAyI4wFcchszg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651763;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9tAcDMRZbzhFugUsKLH//de67Sq1YLrNC/YF4IfMBv4=;
	b=GpJYhxuiU/cUw+uS5fQOAwdSEPpjydRSQK2l27wUkQC3M7IRQLF3WqkCvUvlyweZmzCF
	 u9xPIlKzZRXAJqfnwZBWATV6Z+InDq4Ui6XwMXZQCSyStMFpm1A/07qanepgYMe7fTVMu
	 DEcFYQ+/4oSA0Ps3wqKIefZcq3GTZJ0Ox+ABOSgE7ExhmBhubcF5jc33x5F30dleLC+ew
	 p1RcWksnqICj4Wtan6fs+KY/DdxRlnRg546SUxLNkyO5u3XqrR2t5a2TyQgB+/X0a65bw
	 ADiVBKbbh+nCA/pBcmBe4psskJPJccnyckTQCVWD6BxA3aLJeY09lr2GbNWaYWFtI0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SWbG8JrK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36385606A33F
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 13:56:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SWbG8JrK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63BC71F0093B
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 13:56:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796651762;
	bh=9tAcDMRZbzhFugUsKLH//de67Sq1YLrNC/YF4IfMBv4=;
	h=From:To:Subject:Date;
	b=SWbG8JrKRbMCpklrpaUfnNasrNpbIhOqBRfy20YzKC5UAacVzSndSeFF/oDjMS8qF
	 68EKB2DXO0wmcIWGpd+H05YwiOqWePpYw78j2KA2C5tWQhqSYSSmQUob95EowKgM9f
	 wtVK+dHsoion3GezeYEAfrmPEBdww4pEYKqd3cEdBF7PireM8x874EuMa+Wsmyhwwz
	 6O1A6unE6+TexMsnRBYc1fEIArx+Lj9/0bR4+3s/VY++3aG0P8nDZRBu4/O1Uo7veQ
	 V4zV+kg4he6NKlXlOa5HV5r0w5t3qFWlgHGCQIFTPzXBI++hFVc9oLLq6XkWho+wxc
	 ka8ihksfKCS1g==
From: fdmanana@kernel.org
To: linux-btrfs@vger.kernel.org
Subject: [PATCH 0/6] btrfs: check we log all the csums for an extent
Date: Mon,  7 Dec 2026 13:55:51 +0000
Message-ID: <cover.1796650570.git.fdmanana@suse.com>
X-Mailer: git-send-email 2.53.0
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

From: Filipe Manana <fdmanana@suse.com>

Some refactoring and cleanups plus add checks to verify if we logged all
the csums for an extent, triggering a warning if we did not and fallback
to a transaction commit in that case.

This is actually the same in the following patch:

https://lore.kernel.org/linux-btrfs/3a6d8884bdf54fd6928297bbb9292313ba86f0e5.1796335078.git.fdmanana@suse.com/

But split it into several small patches to make it easier to review and
also because there were actually separate changes bundled together.

Filipe Manana (6):
  btrfs: factor out code to log csums from csum root into a helper
  btrfs: remove redundant log_root parameter from log_csums()
  btrfs: factor out code to log csums from ordered extent into a helper
  btrfs: simplify ordered extent iteration when logging csums
  btrfs: warn when we don't find all the csums we need to log in the csum root
  btrfs: warn when we don't find all the csums we need to log in an ordered extent

 fs/btrfs/tree-log.c | 205 ++++++++++++++++++++++----------------------
 1 file changed, 104 insertions(+), 101 deletions(-)

-- 
2.53.0

