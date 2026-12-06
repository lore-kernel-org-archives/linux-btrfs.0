Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796585666;
	b=G+y7p4uX6iV3jLwaX2i4NQHktgAgzN8p5e1xBcYGM3FM1zJMFunQBVXkYFyWuhshauyy
	 txN9gKpxQ5Y9DQe0iy1uOkwgAFJOSVXzvQvQI7Jk8PTTupfgTHBZfhu9MW9nn5Xo6n+zB
	 ka3hHCFWtLzKvfTeB5M5BiqUEcMLh3+JD2CXX6d6k4di01rnOcCRhMVA4TQFyU9zgKCYy
	 N7iFK88i3kSSHKbgFSI/P0y5nwlqD080WDRlpZXEO9zrBPAC+mvXbNXuL2abnzt15ZBQ9
	 KQ16OitJwdbrBNPok21X7+2tgnNk5/yCQBntISAcJCn56D/9PGaliI/UMnvVYsGADxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796585666;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=R9dLF5pzcP7HdRtSgQUMj85VV/6QZX9FK8t8vyG/sTA=;
	b=NRCeeTTfTH2pVXYWnjIjikwc42debhcfYV4Ws5KzR9ytpAZ0Nt3kgY0bWc3NTEgF6f4w
	 D9/9pZ4ScKF1/XTtSbQtyVyYdGxsOG+/uuFkOXV1X5evT8VdrWtmVuGrLvMye/6yG0YKC
	 QVX23oFyJCj8yNanhapIm0YxJLqJ/XmmBMw0lBlC8QJXcErYtjHTmTxvmybOFgkc6s9LB
	 OY+2NXiX8KtqKYocsBGObs7TDMJK3jgbqF+ZtVToPRl0DEVh5TQRC96nwIIlKnb5xTfQr
	 jE1+p5GNoxL1JYkxBO0GGOwRZaxvcZKEasX8LH0Gbv2UCTbr/qEUaM+zrbDigsy/euw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fi4BB25T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 415E5606A338
	for <linux-btrfs@vger.kernel.org>; Sun,  6 Dec 2026 19:34:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fi4BB25T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDA541F00A1A
	for <linux-btrfs@vger.kernel.org>; Sun,  6 Dec 2026 19:34:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796585666;
	bh=R9dLF5pzcP7HdRtSgQUMj85VV/6QZX9FK8t8vyG/sTA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=fi4BB25TMqJWy7FWQyQM+lGWaMim2qi6d2XLHQCmKoYnjAlx/YC1NcTswye/dMwFa
	 6n0PJPGvPCn2Aopz1eyXj9UvdjdSxwljCw17VukJxcu8L8vcg1M0/AJhQ3CzHcJouM
	 D4Y+FYz6TRlqbY25SNGE2G1Ve1sR2vynnhYCN8YrWCG4LkxLwOHenTQegMPkNkCb51
	 tX9hvzxH/1wUtpdu6pdAi5ObFC5CSYpz58J/6voAs+nASeKtmTosjimIC5WfAJ/ar2
	 l1vf7KjJHL9qdsP6zjmLbAKivgQ2mKyt4ktBs9SoEYZBpw4xxsP5q2q0jxbJKQHZPi
	 AYtsrkuBA07Ug==
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c1a3374400so2014067e87.2
        for <linux-btrfs@vger.kernel.org>; Sun, 06 Dec 2026 11:34:25 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGYP1BvJX8mjPHVAMqPGxvv2ZzzjoansCefA/t+lmrFpKdV0VlIVTCmTp2k+Y7Q+xI/e0Qhg5oy+mizlA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHmAf3hk3rje9KiseyvHgwcGy02E2bmsuz78NY8JdKpcxhDfi78
	OFWtB4RAsJYQGIJdIGQAV39u0AZXofNqPMpAKIg/pJqtZfpOqDNkwEkUtA9G57ql6CN4kPUCGD5
	t3JWScpB6wd/HPWlJ98vc84HUD6dx9Vw=
X-Received: by 2002:a05:6512:b06:b0:5c1:78e5:2003 with SMTP id
 2adb3069b0e04-5c38618dae0mr1983191e87.33.1796585664350; Sun, 06 Dec 2026
 11:34:24 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205040625.15636-1-26031212468@stu.xidian.edu.cn>
In-Reply-To: <20261205040625.15636-1-26031212468@stu.xidian.edu.cn>
From: Filipe Manana <fdmanana@kernel.org>
Date: Sun, 6 Dec 2026 19:33:47 +0000
X-Gmail-Original-Message-ID: <CAL3q7H7gw6Dj9LTimLLe9fSn9QrCGTRoCfMmxngUVCixF+JEYw@mail.gmail.com>
X-Gm-Features: Aa3M54o9q-lkOboLdmQir2fKmmIrQltGv94HpLMGE76ct_e18RkiZrwdpkmjV10
Message-ID: <CAL3q7H7gw6Dj9LTimLLe9fSn9QrCGTRoCfMmxngUVCixF+JEYw@mail.gmail.com>
Subject: Re: [PATCH] btrfs: grab delalloc inode before dropping lock
To: Haoli Zhang <26031212468@stu.xidian.edu.cn>
Cc: dsterba@suse.com, mason@kernel.org, linux-btrfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, 
	syzbot+9b287ab048073bea5a2c@syzkaller.appspotmail.com, 
	25031212117@stu.xidian.edu.cn, byu@xidian.edu.cn
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 4:06=E2=80=AFAM Haoli Zhang
<26031212468@stu.xidian.edu.cn> wrote:
>
> During transaction cleanup, btrfs_destroy_delalloc_inodes() removes an
> inode from the delalloc list while holding root->delalloc_lock, but drops
> the lock before calling igrab(). Inode eviction can then clear the
> delalloc state and free the inode before igrab() has acquired a reference=
.
>
> Call igrab() before releasing root->delalloc_lock. This serializes the
> reference acquisition with the delalloc cleanup performed during
> eviction. Keep page invalidation and iput() after unlocking, as they may
> sleep.
>
> Fixes: fe816d0f1d4c ("btrfs: Fix delalloc inodes invalidation during tran=
saction abort")
> Reported-by: syzbot+9b287ab048073bea5a2c@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3D9b287ab048073bea5a2c
> Co-developed-by: Jinning Zhang <25031212117@stu.xidian.edu.cn>
> Signed-off-by: Jinning Zhang <25031212117@stu.xidian.edu.cn>
> Co-developed-by: Bin Yu <byu@xidian.edu.cn>
> Signed-off-by: Bin Yu <byu@xidian.edu.cn>
> Signed-off-by: Haoli Zhang <26031212468@stu.xidian.edu.cn>

Reviewed-by: Filipe Manana <fdmanana@suse.com>

I've pushed it to the for-next branch on github with a slightly
updated change log.

I also changed the subject to be more specific:

"btrfs: grab inode before dropping lock in btrfs_destroy_delalloc_inodes()"

Thanks.

> ---
>  fs/btrfs/disk-io.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
>
> diff --git a/fs/btrfs/disk-io.c b/fs/btrfs/disk-io.c
> --- a/fs/btrfs/disk-io.c
> +++ b/fs/btrfs/disk-io.c
> @@ -4470,10 +4470,10 @@ static void btrfs_destroy_delalloc_inodes(struct =
btrfs_root *root)
>                 btrfs_del_delalloc_inode(btrfs_inode);
> -               spin_unlock(&root->delalloc_lock);
>
>                 /*
>                  * Make sure we get a live inode and that it'll not disap=
pear
>                  * meanwhile.
>                  */
>                 inode =3D igrab(&btrfs_inode->vfs_inode);
> +               spin_unlock(&root->delalloc_lock);
>                 if (inode) {
>                         unsigned int nofs_flag;
> --
> 2.43.0
>
>
