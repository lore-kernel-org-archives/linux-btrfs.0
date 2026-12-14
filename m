Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261783;
	b=soRoS9TZkugX15g/TNEMRVR/qA0Dv6AFl07rooFz+b2QAOU8IMZa82tcJavGiUC3VSSd
	 rHhCkUrpmnPpk3uv400At8VS+oEWc+y7vtEq4gVhwMPF4Cm4LzBtYvnTh1YiWUCgS9mEc
	 7N9tbHnVnR4T/LMmTU6mjNOuBq0Hrih9eO0R9Fe+cCGPdfnIEdd3f10bTz60RQjwXQtKr
	 KxnHCWaJqHHWDQQHWn5WKgTRXbX6OLEcwhtj/Wnf8Xs1LONEh/Y5JLooszmyCnh7A/Aqr
	 FTG0+lsk83HPPt8XlAUgUQUx484qtZIo3QHnYlYnvZqqtFSyBrvbL+SCa1RJaCI+bUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261783;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=TI27IWJ9YRn4acBPgWRmfn85at3o9/u9ESL36XFHg4g=;
	b=zxhvKzziDjVNokDpP3OvyvBD3KAsH5rZ+eEOmi+azYMa26AxzAahfYBDRFd4PLeybHmH
	 uhBHgV9b/hmsqAwZ9Y3MRscksFeH+52FuTW9KDgFWSJNyec0ZDYDMmrywhCGA1TeRsBP4
	 eN0TJJ4aASKkD2p6xpM7xYijQ5Vg9xaoVw5KqGg9xkECseIDsbn5jzdZl04eEetnOA+WM
	 uXx05rqQxGkmHtBpMUgZ45cB+vsglayx8kF8jOJVzaAgH0e3X5CkNrXTJCCUYMH00evIV
	 zkvXmzg/Gfxlgzbi+3szFa0jEXumXnZY4Pbbp0NVGvE1I1JGnxFJcHnSJSQ5wL9fTWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Img+zuRG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAA80606A33C
	for <linux-btrfs@vger.kernel.org>; Mon, 14 Dec 2026 15:23:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Img+zuRG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C93661F00936
	for <linux-btrfs@vger.kernel.org>; Mon, 14 Dec 2026 15:23:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797261782;
	bh=TI27IWJ9YRn4acBPgWRmfn85at3o9/u9ESL36XFHg4g=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Img+zuRGMzJvQYp0A9TK+J93GZ1U+H9PPKLK5uZ+NG9ZZFvRuj5aKJcJRfstu3/sV
	 EvQIBvlx4kryyi0gNMkFp/bYwMVL4yTpyU/zuHsoAgnOA6wn981VZOauuksxwW/3V2
	 2MosRADKIGcoq+o8GxFNSWAK6muZ4ZTBqR9uOd7DHH5hj6goz8hEEtzzAWkihWJAjW
	 gQo1Fxsm4Vt7MJNPzTfGpeCGLQKgcPlwh7BtypUfDBZJm7hkvDvIpi2n/ocTzR1J0Y
	 gktZ3hNn1MASE47emBRIG8x3Chj/p4/dFgc36uwSmWGM4L+wvVKiGaLlXkRUQ2yOWa
	 JCFOKVtXFrd2Q==
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3ae5ab4fcdcso32638391fa.3
        for <linux-btrfs@vger.kernel.org>; Mon, 14 Dec 2026 07:23:02 -0800 (PST)
X-Gm-Message-State: AB4q+uHf3G6WGB3RX/P0/t7KHom2sH9HId0qI7NRgKQa4L44r8+EKM+A
	6/4zx7R/kEpwdP/Ncykm02idKpFeOef7Fe1xtKyfjs67WUb/1qRA9r1EnvbJC26pZ5wLR30/rEA
	AH5afysFO8WtjVFkl9eSUkSE34Q8rvP0=
X-Received: by 2002:a05:6512:31c9:b0:5c3:a764:15e8 with SMTP id
 2adb3069b0e04-5c5189866f1mr1482715e87.40.1797261781187; Mon, 14 Dec 2026
 07:23:01 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1797225828.git.wqu@suse.com>
In-Reply-To: <cover.1797225828.git.wqu@suse.com>
From: Filipe Manana <fdmanana@kernel.org>
Date: Mon, 14 Dec 2026 15:22:24 +0000
X-Gmail-Original-Message-ID: <CAL3q7H4xQq0uAmyWad95EPi-EgNKqDkfzVQJ65yDf5rohVyRag@mail.gmail.com>
X-Gm-Features: Aa3M54raC3dkrWlp1zoYns81wuIX-Q3BWTjXvamq2TZFL-G3TpEfr5IeR6zelsU
Message-ID: <CAL3q7H4xQq0uAmyWad95EPi-EgNKqDkfzVQJ65yDf5rohVyRag@mail.gmail.com>
Subject: Re: [PATCH 0/2] btrfs: fix two qgroup data reserved space leak when a
 transaction is aborted
To: Qu Wenruo <wqu@suse.com>
Cc: linux-btrfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 5:27=E2=80=AFAM Qu Wenruo <wqu@suse.com> wrote:
>
> The first one is to release the qgroup reserved data space attached to
> delayed_refs->dirty_extents after a transaction is aborted.
>
> The second one is to release the qgroup reserved space during
> btrfs_qgroup_account_extents(), where btrfs_qgroup_account_extent() can
> fail, and later abort the transaction.
>
> Qu Wenruo (2):
>   btrfs: qgroup: free data reservation of dirty extent records on abort
>   btrfs: qgroup: free data reservation when account_extents fails on a
>     record

Reviewed-by: Filipe Manana <fdmanana@suse.com>

Looks good, thanks.

>
>  fs/btrfs/delayed-ref.c | 4 ++--
>  fs/btrfs/qgroup.c      | 4 +++-
>  2 files changed, 5 insertions(+), 3 deletions(-)
>
> --
> 2.56.1
>
>
